package com.embabel.template.aop;


import com.embabel.agent.domain.io.UserInput;
import com.embabel.template.agent.Story;
import com.embabel.template.agent.WriteAndReviewAgent;
import org.springframework.aot.hint.MemberCategory;
import org.springframework.aot.hint.RuntimeHints;
import org.springframework.aot.hint.RuntimeHintsRegistrar;
import org.springframework.context.annotation.ImportRuntimeHints;


public class AgentReflectionHints implements RuntimeHintsRegistrar {

    @Override
    public void registerHints(RuntimeHints hints, ClassLoader classLoader) {
        // Register reflection hints for Story
        hints.reflection().registerType(Story.class, builder -> builder
                .withMembers(
                        MemberCategory.INVOKE_PUBLIC_CONSTRUCTORS,
                        MemberCategory.DECLARED_FIELDS,
                        MemberCategory.INVOKE_PUBLIC_METHODS
                ));

        // Register reflection hints for WriteAndReviewAgent
        hints.reflection().registerType(WriteAndReviewAgent.class, builder -> builder
                .withMembers(
                        MemberCategory.INVOKE_PUBLIC_CONSTRUCTORS,
                        MemberCategory.DECLARED_FIELDS,
                        MemberCategory.INVOKE_PUBLIC_METHODS
                ));

    }
}
