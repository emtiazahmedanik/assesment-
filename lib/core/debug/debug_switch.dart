/// Makes the next load or save fail once.
class DebugSwitch {
  bool failNextLoad = false;
  bool failNextSave = false;
}

final debugSwitch = DebugSwitch();
