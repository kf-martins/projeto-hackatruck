#include <Arduino.h>
#include <ESP8266WiFi.h>
#include <ESP8266HTTPClient.h>
#include <ArduinoJson.h>
#include <Servo.h>

#define WIFI_SSID "HackaTruckIoT"
#define WIFI_PASSWORD "iothacka"
#define URL "http://192.168.128.91:1880/getTrash"

#define motorPin 14

Servo motor;
int posMotor;
int state = 0;

WiFiClient client;
HTTPClient http;

void setup() {
    motor.attach(motorPin);
    posMotor = motor.read();

    Serial.begin(115200);
    WiFi.begin(WIFI_SSID, WIFI_PASSWORD);

    Serial.print("Connecting to WiFi");
    while (WiFi.status() != WL_CONNECTED) {
        delay(500);
        Serial.print(".");
    }
    Serial.println("\nWifi Connected!");
    Serial.print("IP Address: ");
    Serial.println(WiFi.localIP());

    delay(2000);
}

int getLixeiraState() {
    if (http.begin(client, URL)) {
        int httpCode = http.GET();

        if (httpCode > 0) {
            String payload = http.getString();
            // Serial.println("Server Response:");
            // Serial.println(payload);

            StaticJsonDocument<256> doc;
            DeserializationError error = deserializeJson(doc, payload);

            if (error) {
                Serial.print("JSON deserialization failed: ");
                Serial.println(error.c_str());
            } else {
                if (doc.size() > 0) {
                    JsonObject lixeira = doc[0];

                    int presencaHumano = lixeira["presencaHumano"];

                    Serial.print("Presenca humano: ");
                    bool isPresent = (presencaHumano == 1);
                    Serial.println(isPresent ? "Sim" : "Não");

                    http.end();
                    return isPresent;
                } else {
                   Serial.println("Erro: Array JSON recebido está vazio.");
                }
            }
        } else {
            Serial.printf("[HTTP] GET... failed, error: %s\n", http.errorToString(httpCode).c_str());
        }
        http.end();
    } else {
        Serial.printf("[HTTP] Unable to connect\n");
    }
    return 0;
}


void travar() {
    Serial.println("==== TRAVANDO =====");
    motor.write(posMotor);

}

void destravar() {
    Serial.println("==== DESTRAVANDO =====");
    motor.write(posMotor-90);
}

void loop() {
  int newState = getLixeiraState();

  if(state != newState)
      if (newState == 1) {
          destravar();
          delay(5000);
          state = 1;
      } else {
          travar();
          state = 0;
      }

    delay(1000);
}