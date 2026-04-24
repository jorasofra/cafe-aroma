from abc import ABC, abstractmethod
from typing import Any

class IObserver(ABC):
    @abstractmethod
    def update(self, subject: Any) -> None:
        pass

class Subject:
    def __init__(self):
        self._observers: list[IObserver] = []

    def attach(self, observer: IObserver) -> None:
        if observer not in self._observers:
            self._observers.append(observer)
    
    def detach(self, observer: IObserver) -> None:
        if observer in self._observers:
            self._observers.remove(observer)

    def notify(self, data: Any) -> None:
        for observer in self._observers:
            observer.update(data)