1(b) Arduino – Blink LED on Pin 13

void setup()
{
  pinMode(13, OUTPUT);
}

void loop()
{
  digitalWrite(13, HIGH);
  delay(1000);

  digitalWrite(13, LOW);
  delay(1000);
}


---

2(b) Arduino – Fade LED using PWM

int led = 9;
int brightness = 0;

void setup()
{
  pinMode(led, OUTPUT);
}

void loop()
{
  for(brightness = 0; brightness <= 255; brightness++)
  {
    analogWrite(led, brightness);
    delay(10);
  }

  for(brightness = 255; brightness >= 0; brightness--)
  {
    analogWrite(led, brightness);
    delay(10);
  }
}


---

3(b) Arduino – LDR Sensor with LED

int ldr = A0;
int led = 13;
int value;

void setup()
{
  pinMode(led, OUTPUT);
}

void loop()
{
  value = analogRead(ldr);

  if(value < 500)
  {
    digitalWrite(led, HIGH);
  }
  else
  {
    digitalWrite(led, LOW);
  }

  delay(500);
}


---

4(b) Arduino – DHT11 Temperature Sensor

#include <DHT.h>

#define DHTPIN 2
#define DHTTYPE DHT11

DHT dht(DHTPIN, DHTTYPE);

void setup()
{
  Serial.begin(9600);
  dht.begin();
}

void loop()
{
  float temp = dht.readTemperature();

  Serial.print("Temperature: ");
  Serial.println(temp);

  delay(2000);
}


---

5(b) Raspberry Pi – Button Controls LED

import RPi.GPIO as GPIO
import time

button = 17
led = 18

GPIO.setmode(GPIO.BCM)

GPIO.setup(button, GPIO.IN)
GPIO.setup(led, GPIO.OUT)

while True:
    if GPIO.input(button) == 1:
        GPIO.output(led, 1)
    else:
        GPIO.output(led, 0)


---

6(b) Raspberry Pi – Traffic Light LEDs

import RPi.GPIO as GPIO
import time

red = 17
yellow = 18
green = 27

GPIO.setmode(GPIO.BCM)

GPIO.setup(red, GPIO.OUT)
GPIO.setup(yellow, GPIO.OUT)
GPIO.setup(green, GPIO.OUT)

while True:
    GPIO.output(red, 1)
    time.sleep(2)
    GPIO.output(red, 0)

    GPIO.output(yellow, 1)
    time.sleep(2)
    GPIO.output(yellow, 0)

    GPIO.output(green, 1)
    time.sleep(2)
    GPIO.output(green, 0)


---

7(b) Raspberry Pi – Blink LED

import RPi.GPIO as GPIO
import time

led = 18

GPIO.setmode(GPIO.BCM)
GPIO.setup(led, GPIO.OUT)

while True:
    GPIO.output(led, 1)
    time.sleep(1)

    GPIO.output(led, 0)
    time.sleep(1)


---

8(b) Arduino – Display LDR Readings

int ldr = A0;
int value;

void setup()
{
  Serial.begin(9600);
}

void loop()
{
  value = analogRead(ldr);

  Serial.print("Light Value: ");
  Serial.println(value);

  delay(500);
}


---

9(b) Arduino – Temperature Sensor with LED

int tempSensor = A0;
int led = 13;
int value;

void setup()
{
  pinMode(led, OUTPUT);
}

void loop()
{
  value = analogRead(tempSensor);

  if(value > 500)
  {
    digitalWrite(led, HIGH);
  }
  else
  {
    digitalWrite(led, LOW);
  }

  delay(500);
}


---

10(b) Arduino – GSM Module Send SMS

#include <SoftwareSerial.h>

SoftwareSerial gsm(9,10);

int button = 2;

void setup()
{
  pinMode(button, INPUT);
  gsm.begin(9600);
}

void loop()
{
  if(digitalRead(button) == HIGH)
  {
    gsm.println("AT+CMGF=1");
    delay(1000);

    gsm.println("AT+CMGS=\"9876543210\"");
    delay(1000);

    gsm.println("Button Pressed!");
    delay(1000);

    gsm.write(26);

    delay(5000);
  }
}


---

11(b) Arduino – Bluetooth HC-05 LED Control

char data;

void setup()
{
  Serial.begin(9600);
  pinMode(13, OUTPUT);
}

void loop()
{
  if(Serial.available())
  {
    data = Serial.read();

    if(data == '1')
    {
      digitalWrite(13, HIGH);
    }

    if(data == '0')
    {
      digitalWrite(13, LOW);
    }
  }
}


---

12(b) Arduino – LED Blink Speed using Potentiometer

int pot = A0;
int led = 13;
int value;

void setup()
{
  pinMode(led, OUTPUT);
}

void loop()
{
  value = analogRead(pot);

  digitalWrite(led, HIGH);
  delay(value);

  digitalWrite(led, LOW);
  delay(value);
}


---

13(b) Raspberry Pi – Blink LED with Messages

import RPi.GPIO as GPIO
import time

led = 18

GPIO.setmode(GPIO.BCM)
GPIO.setup(led, GPIO.OUT)

while True:
    GPIO.output(led, 1)
    print("LED ON")
    time.sleep(1)

    GPIO.output(led, 0)
    print("LED OFF")
    time.sleep(1)


---

14(b) Raspberry Pi Pico – LDR using MicroPython

from machine import ADC
import time

ldr = ADC(26)

while True:
    value = ldr.read_u16()

    print("Light Intensity =", value)

    time.sleep(1)


---

15(b) Cloud Platform Data Logging

Steps:

1. Create account in cloud platform like ThingSpeak.


2. Create a new channel.


3. Get Write API Key.


4. Connect Arduino/Raspberry Pi to internet.


5. Send sensor data using HTTP request.


6. View logged data in graphs on cloud dashboard.



Example Arduino Code

#include <ESP8266WiFi.h>

const char* ssid = "WiFi_Name";
const char* password = "WiFi_Password";

void setup()
{
  Serial.begin(9600);
  WiFi.begin(ssid, password);

  while(WiFi.status() != WL_CONNECTED)
  {
    delay(1000);
  }

  Serial.println("Connected");
}

void loop()
{
  Serial.println("Sending Data to Cloud");

  delay(5000);
}




1(a) 8051 – 8-bit Addition of Two Numbers

ORG 0000H

MOV A, #25H      ; First number
MOV R0, #15H     ; Second number

ADD A, R0        ; Add numbers

MOV 30H, A       ; Store result at memory location 30H

JNC NOCARRY      ; Jump if no carry
SETB P1.0        ; Carry occurred → LED ON

NOCARRY:
END


---

2(a) 8051 – 16-bit Addition

ORG 0000H

; First 16-bit number = 1234H
MOV 30H, #34H
MOV 31H, #12H

; Second 16-bit number = 1111H
MOV 32H, #11H
MOV 33H, #11H

; Add lower byte
MOV A, 30H
ADD A, 32H
MOV 40H, A

; Add higher byte with carry
MOV A, 31H
ADDC A, 33H
MOV 41H, A

; Display lower byte on Port1
MOV P1, 40H

END


---

3(a) 8051 – 16-bit Subtraction

ORG 0000H

; First number
MOV 30H, #45H
MOV 31H, #23H

; Second number
MOV 32H, #12H
MOV 33H, #11H

; Subtract lower byte
MOV A, 30H
CLR C
SUBB A, 32H
MOV 40H, A

; Subtract higher byte
MOV A, 31H
SUBB A, 33H
MOV 41H, A

JC BORROW

MOV P2, #00H
SJMP STOP

BORROW:
MOV P2, #FFH

STOP:
END


---

4(a) 8051 – Multiply Two 16-bit Numbers

ORG 0000H

MOV A, #05H
MOV B, #04H

MUL AB

MOV 40H, A
MOV 41H, B

END


---

5(a) 8051 – Divide Two 16-bit Numbers

ORG 0000H

MOV A, #20H
MOV B, #04H

DIV AB

MOV R0, A      ; Quotient
MOV R1, B      ; Remainder

END


---

6(a) 8051 – Logical AND, OR, XOR

ORG 0000H

MOV A, #55H
MOV R0, #0FH

; AND
ANL A, R0
MOV 30H, A

; OR
MOV A, #55H
ORL A, R0
MOV 31H, A

; XOR
MOV A, #55H
XRL A, R0
MOV 32H, A

END


---

7(a) 8051 – Transfer Data Using Indirect Addressing

ORG 0000H

MOV R0, #40H
MOV A, #25H

MOV @R0, A

END


---

8(a) 8051 – Find Greatest of Two Numbers

ORG 0000H

MOV A, #45H
MOV R0, #30H

CLR C
SUBB A, R0

JC SECOND

MOV P1, #45H
SJMP STOP

SECOND:
MOV P1, #30H

STOP:
END


---

9(a) 8051 – Find Smallest Number

ORG 0000H

MOV A, #25H
MOV R0, #40H

CLR C
SUBB A, R0

JC FIRST

MOV P0, #40H
SJMP STOP

FIRST:
MOV P0, #25H

STOP:
END


---

10(a) 8051 – Right Shift Operation

ORG 0000H

MOV A, #48H

CLR C
RRC A

MOV 30H, A

END


---

11(a) 8051 – Left Shift Operation

ORG 0000H

MOV A, #22H

RL A

MOV P1, A

END


---

12(a) Embedded C – Add Two 8-bit Numbers and Display on LCD

#include <reg51.h>

void main()
{
    unsigned char a = 20;
    unsigned char b = 15;
    unsigned char sum;

    sum = a + b;

    P1 = sum;   // Display result on Port1

    while(1);
}


---

13(a) 8051 – 16-bit Subtraction with Borrow Indication

ORG 0000H

MOV 30H, #22H
MOV 31H, #11H

MOV 32H, #44H
MOV 33H, #11H

MOV A, 30H
CLR C
SUBB A, 32H
MOV 40H, A

MOV A, 31H
SUBB A, 33H
MOV 41H, A

JC NEGATIVE

MOV P2, #00H
SJMP END1

NEGATIVE:
MOV P2, #FFH

END1:
END


---

14(a) 8051 – AND and OR Operations on Separate Ports

ORG 0000H

MOV A, #55H
MOV R0, #0FH

; AND operation
ANL A, R0
MOV P1, A

; OR operation
MOV A, #55H
ORL A, R0
MOV P2, A

END


---

15(a) 8051 – Division and Display Quotient & Remainder

ORG 0000H

MOV A, #24H
MOV B, #05H

DIV AB

MOV P0, A     ; Quotient
MOV P1, B     ; Remainder

END
