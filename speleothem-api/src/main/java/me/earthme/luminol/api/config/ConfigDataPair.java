package me.earthme.luminol.api.config;

import org.jetbrains.annotations.NotNull;
import org.jetbrains.annotations.Nullable;

public record ConfigDataPair(
        @NotNull String key,
        @Nullable Object value,
        @Nullable String comment,
        @Nullable String[] suggestions
) {
}
