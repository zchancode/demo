package com.demo;

import picocli.CommandLine;
import picocli.CommandLine.Command;
import picocli.CommandLine.Option;

import java.util.concurrent.Callable;

@Command(name = "demo-app", mixinStandardHelpOptions = true,
        description = "Demo Java Gradle Application")
public class Main implements Callable<Integer> {

    @Option(names = {"-n", "--name"}, description = "Your name", defaultValue = "World")
    String name;

    @Override
    public Integer call() {
        System.out.printf("Hello, %s!%n", name);
        return 0;
    }

    public static void main(String[] args) {
        System.exit(new CommandLine(new Main()).execute(args));
    }
}