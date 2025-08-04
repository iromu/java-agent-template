package com.embabel.template;

import org.jline.utils.AttributedString;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Primary;
import org.springframework.shell.ResultHandler;

@Configuration
public class ShellErrorHandlerConfig {

    @Bean
    @Primary
    public ResultHandler<Throwable> throwableResultHandler() {
        return throwable -> {
            // Print full stack trace to stderr
            throwable.printStackTrace(System.out);
            // Optionally rethrow if you want to crash the shell session
            // throw new RuntimeException(throwable); // optional, not required in most cases
        };
    }
}
