# Blueprint

## Overview

This document outlines the plan for developing the Flutter counter application.

## Current Task

The current task is to modify the existing counter screen to include buttons for incrementing, decrementing, and resetting the counter.

### Plan

1.  **Convert to StatefulWidget:** The existing `CounterScreen` is a `StatelessWidget`. It will be converted to a `StatefulWidget` to manage the state of the counter.
2.  **Add Buttons:** Three `FloatingActionButton` widgets will be added to the screen for the following actions:
    *   Increment the counter.
    *   Decrement the counter.
    *   Reset the counter to zero.
3.  **Implement Logic:** The `onPressed` callbacks for each button will be implemented to update the counter's state using `setState`.
4.  **Update UI:** The UI will be updated to display the new buttons and the current counter value.