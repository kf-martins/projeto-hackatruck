import UIKit
import AVFoundation
import Vision

extension UIInterfaceOrientation {
    var videoRotationAngle: CGFloat {
        switch self {
        case .portrait:
            return 90
        case .portraitUpsideDown:
            return 270
        case .landscapeRight:
            return 0
        case .landscapeLeft:
            return 180
        default:
            return 90
        }
    }
}

class CameraViewController: UIViewController, AVCaptureVideoDataOutputSampleBufferDelegate {

    var session: AVCaptureSession?
    var device: AVCaptureDevice?
    var input: AVCaptureDeviceInput?
    var videoOutput: AVCaptureVideoDataOutput?
    var previewLayer: AVCaptureVideoPreviewLayer?
    
    private let detectionBorderLayer = CAShapeLayer() // animacao
    
    private var visionRequests = [VNRequest]()
    private let videoOutputQueue = DispatchQueue(label: "videoOutputQueue")
    
    private var isActionInProgress = false
    
    private let backButton: UIButton = {
        let button = UIButton(type: .system)
        let config = UIImage.SymbolConfiguration(pointSize: 20, weight: .bold, scale: .large)
        button.setImage(UIImage(systemName: "xmark", withConfiguration: config), for: .normal)
        button.tintColor = .white
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black
        
        view.addSubview(backButton)
        view.bringSubviewToFront(backButton)
        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
        setupConstraints()

        #if targetEnvironment(simulator)
        if ProcessInfo.processInfo.environment["XCODE_RUNNING_FOR_PREVIEWS"] == "1" {
            addPreviewPlaceholder()
            return
        }
        #endif
        
        setupDetectionBorder()
        
        checkCameraPermissions()
    }
    
    private func setupDetectionBorder() {
            detectionBorderLayer.lineWidth = 6.0
            detectionBorderLayer.fillColor = UIColor.clear.cgColor
            detectionBorderLayer.strokeColor = UIColor.red.cgColor
            detectionBorderLayer.frame = view.bounds
            
            view.layer.insertSublayer(detectionBorderLayer, at: 1)
        }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        DispatchQueue.global(qos: .background).async {
            self.session?.startRunning()
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        self.session?.stopRunning()
    }
    
    @objc private func backButtonTapped() {
        self.dismiss(animated: true, completion: nil)
    }

    private func setupConstraints() {
        NSLayoutConstraint.activate([
            backButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            backButton.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
        ])
    }
    
    private func addPreviewPlaceholder() {
        let label = UILabel(frame: view.bounds)
        label.text = "Câmera indisponível no Preview"
        label.textColor = .white
        label.textAlignment = .center
        view.addSubview(label)
    }

    private func checkCameraPermissions() {
        let status = AVCaptureDevice.authorizationStatus(for: .video)
        switch status {
        case .authorized:
            self.setupCamera()
        case .notDetermined:
            AVCaptureDevice.requestAccess(for: .video) { granted in
                if granted {
                    DispatchQueue.main.async {
                        self.setupCamera()
                    }
                }
            }
        default:
            break
        }
    }

    private func setupCamera() {
        session = AVCaptureSession()
        session?.sessionPreset = .hd1280x720

        device = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: .front)
        guard let device = device else { return }
        
        do {
            input = try AVCaptureDeviceInput(device: device)
        } catch { return }
        
        if let input = input, session?.canAddInput(input) == true {
            session?.addInput(input)
        }
        
        videoOutput = AVCaptureVideoDataOutput()
        videoOutput?.setSampleBufferDelegate(self, queue: videoOutputQueue)
        videoOutput?.alwaysDiscardsLateVideoFrames = true
        
        if let videoOutput = videoOutput, session?.canAddOutput(videoOutput) == true {
            session?.addOutput(videoOutput)
        }

        previewLayer = AVCaptureVideoPreviewLayer(session: session!)
        previewLayer?.videoGravity = .resizeAspectFill
        if let previewLayer = previewLayer {
            view.layer.insertSublayer(previewLayer, at: 0)
        }
        
        setupVision()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        previewLayer?.frame = view.bounds
        
        detectionBorderLayer.frame = view.bounds
        detectionBorderLayer.path = UIBezierPath(rect: view.bounds).cgPath
        
        if let connection = self.previewLayer?.connection,
           let windowScene = view.window?.windowScene {
            connection.videoRotationAngle = windowScene.interfaceOrientation.videoRotationAngle
        }
    }
    
    private func setupVision() {
        let humanDetectionRequest = VNDetectHumanRectanglesRequest(completionHandler: handleHumanDetection)
        self.visionRequests = [humanDetectionRequest]
    }
    
    private func handleHumanDetection(request: VNRequest, error: Error?) {
        DispatchQueue.main.async {
            guard let results = request.results as? [VNHumanObservation] else { return }
            
            let proximityThreshold: CGFloat = 0.75
            var isHumanClose = false
            
            for observation in results {
                if observation.boundingBox.height > proximityThreshold {
                    isHumanClose = true
                     print("Humano próximo detectado! Altura: \(observation.boundingBox.height)")
                    break
                }
            }
            
            //animacao
            let newColor: UIColor = isHumanClose ? .green : .red
            if self.detectionBorderLayer.strokeColor != newColor.cgColor {
                let animation = CABasicAnimation(keyPath: "strokeColor")
                animation.fromValue = self.detectionBorderLayer.strokeColor
                animation.toValue = newColor.cgColor
                animation.duration = 0.2
                self.detectionBorderLayer.add(animation, forKey: "strokeColorAnimation")
                self.detectionBorderLayer.strokeColor = newColor.cgColor
            }
            
            if isHumanClose {
                if !self.isActionInProgress {
                    print("Humano PRÓXIMO detectado! Acionando ação...")
                    self.triggerAction(humanDetected: true)
                }
            } else {
                if self.isActionInProgress {
                    print("Nenhum humano próximo detectado. Resetando.")
                    self.triggerAction(humanDetected: false)
                }
            }
        }
    }
    
    private func triggerAction(humanDetected: Bool) {
        if humanDetected {
            isActionInProgress = true
            
            print("=============================")
            print("AÇÃO: Abrir a lixeira!")
            print("=============================")
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
                self.isActionInProgress = false
            }
        } else {
            isActionInProgress = false
        }
    }
    
    func captureOutput(_ output: AVCaptureOutput, didOutput sampleBuffer: CMSampleBuffer, from connection: AVCaptureConnection) {
        guard let pixelBuffer = CMSampleBufferGetImageBuffer(sampleBuffer) else { return }
        
        let imageRequestHandler = VNImageRequestHandler(cvPixelBuffer: pixelBuffer, options: [:])
        
        do {
            try imageRequestHandler.perform(self.visionRequests)
        } catch {
            print(error)
        }
    }
}
