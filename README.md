# Pulse-width-modulation-PWM-generator
An 8 bit PWM signal generator. The pulse width is controlled by an 8-bit duty_cycle input an an enable signal.
## Module's and their descriptions:
1) pwm_counter: Provides the circuit's time base by generating a constantly repeating 0-255 digital ramp that defines the PWM period.
2) pwm_generator: Compares the counter and duty cycle values to generate the PWM signal when enabled.
3) PWM_top: integrates the both counter and generator modules using structural modelling.
4) pwm_testbench: Testbench verifies the PWM module's functionality by checking it's initial disabled state, testing it's activation with a low duty cycle(10%), and validating it's dynamic response by changing to a duty cycle from 10% to 90% during operation.
##Visual Validation
Performing a detailed analysis of the waveforms to visually confirm that the pwm_signal output corresponded exactly to  the expected behaviour at each stage of the test.
