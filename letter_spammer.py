import threading

import keyboard


LETTERS = "abcdefghijklmnopqrstuvwxyz"
BURST_SIZE = 6


class LetterSpammer:
    def __init__(self):
        self.running = False
        self.stop_event = threading.Event()
        self.worker = None

    def start(self):
        if self.running:
            return
        self.running = True
        self.stop_event.clear()
        self.worker = threading.Thread(target=self.loop, daemon=True)
        self.worker.start()
        print("Старт: печатаю английские буквы.")

    def stop(self):
        if not self.running:
            return
        self.running = False
        self.stop_event.set()
        print("Стоп.")

    def loop(self):
        while not self.stop_event.is_set():
            for _ in range(BURST_SIZE):
                if self.stop_event.is_set():
                    break
                keyboard.write(LETTERS, delay=0, restore_state_after=False, exact=True)

    def run(self):
        print("F6 = старт, F7 = стоп, Ctrl+C = выход.")
        keyboard.add_hotkey("f6", self.start)
        keyboard.add_hotkey("f7", self.stop)
        try:
            keyboard.wait()
        except KeyboardInterrupt:
            self.stop()


if __name__ == "__main__":
    LetterSpammer().run()
