import 'package:education_app/core/extensions/context_extension.dart';
import 'package:flutter/material.dart';

class NestedBackButtonRz extends StatelessWidget {
  const NestedBackButtonRz({super.key});

  @override
  Widget build(BuildContext context) {
    /* 'WillPopScope' is now deprecated. I work was traditionally used to handle
    or intercept the system's back button gesture. Now we need to use 'PopScope'

// My old code:
    return WillPopScope(
      onWillPop: () async {
           try {
            context.popRz();
            return false;
          } catch(_) {
            return true;
          }
        },
        child: .....
      }
    );
     */
    //New Code:
    return PopScope(
      canPop: false,  // Prevents the user from popping the page automatically.
      onPopInvokedWithResult: (didPop, _) async {
        if(didPop) {
          return; // Already popped, nothing to do.
        }
        // Already popped, nothing to do:
        try {
          context.popRz();
        } catch(_) {
          Navigator.pop(context);
        }
      },
      child: IconButton(
          onPressed: () {
            try {
              context.popRz();  // This pop work on our custom stuck where we temporary stored our custom navigation item pages.
            } catch(_) {
              Navigator.pop(context);
            }
          },
          icon: Theme.of(context).platform == TargetPlatform.iOS
              ? const Icon(Icons.arrow_back_ios_new) : const Icon(Icons.arrow_back),
      ),
    );
  }
}

/*
In Flutter, WillPopScope was traditionally used to handle or intercept the
system's back button gesture. However, it is now deprecated
(starting from Flutter v3.12) and has been replaced by the PopScope widget.
Why the Change?The migration to PopScope was driven by Android 14's Predictive
Back Gesture.WillPopScope worked asynchronously—it decided at the moment the
back button was pressed whether to pop.PopScope works synchronously;

it requires you to set the canPop state ahead of time so the system knows
whether to even start the back animation.How to Use the New PopScopeYou should
wrap your Scaffold (or the widget where you want to intercept navigation)
with PopScope.
It uses two primary properties:canPop: A boolean that controls whether the
route can be popped. If false, the back gesture is blocked.
onPopInvokedWithResult: A callback triggered when a pop attempt occurs
(whether successful or blocked).Example: Migration from WillPopScope to
PopScopeOld Method (WillPopScope):dartWillPopScope(
  onWillPop: () async {
    // Return true to allow pop, false to block
    return _myCondition;
  },
  child: const Scaffold(...),
)

New Method (PopScope):dartPopScope(
  canPop: false, // Prevents the user from popping the page automatically
  onPopInvokedWithResult: (didPop, result) async {
    if (didPop) {
      return; // Already popped, nothing to do
    }
    // Handle custom logic here (e.g., showing an exit dialog)
    final bool shouldPop = await _showExitConfirmationDialog();
    if (shouldPop && context.mounted) {
      Navigator.of(context).pop(); // Manually pop if allowed
    }
  },
  child: const Scaffold(...),
)
 */