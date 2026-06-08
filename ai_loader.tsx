import * as React from "react";

interface LoaderProps {
  size?: number; 
  text?: string;
  isListening?: boolean;
}

export const AILoader: React.FC<LoaderProps> = ({ size = 180, text = "Generating", isListening = false }) => {
  const letters = text.split("");

  return (
    <div className={`flex items-center justify-center transition-all duration-700 ${isListening ? 'scale-110' : 'scale-100'}`}>
      <div
        className="relative flex items-center justify-center font-inter select-none"
        style={{ width: size, height: size }}
      >
        {letters.map((letter, index) => (
          <span
            key={index}
            className="inline-block text-slate-800 dark:text-white opacity-40 animate-loaderLetter font-bold tracking-widest"
            style={{ 
              animationDelay: `${index * 0.1}s`,
              fontSize: size * 0.12
            }}
          >
            {letter}
          </span>
        ))}
        <div
          className="absolute inset-0 rounded-full animate-loaderCircle"
        ></div>
      </div>
      <style jsx>{`
        @keyframes loaderCircle {
          0% {
            transform: rotate(0deg);
            box-shadow:
              0 6px 12px 0 #38bdf8 inset,
              0 12px 18px 0 #005dff inset,
              0 36px 36px 0 #1e40af inset,
              0 0 15px 5px rgba(56, 189, 248, 0.4);
          }
          50% {
            transform: rotate(180deg);
            box-shadow:
              0 6px 12px 0 #60a5fa inset,
              0 12px 6px 0 #0284c7 inset,
              0 24px 36px 0 #005dff inset,
              0 0 25px 10px rgba(0, 93, 255, 0.3);
          }
          100% {
            transform: rotate(360deg);
            box-shadow:
              0 6px 12px 0 #4dc8fd inset,
              0 12px 18px 0 #005dff inset,
              0 36px 36px 0 #1e40af inset,
              0 0 15px 5px rgba(56, 189, 248, 0.4);
          }
        }
        @keyframes loaderLetter {
          0%, 100% {
            opacity: 0.4;
            transform: translateY(0);
          }
          20% {
            opacity: 1;
            transform: scale(1.15);
          }
          40% {
            opacity: 0.7;
            transform: translateY(-2px);
          }
        }
        .animate-loaderCircle {
          animation: loaderCircle 4s cubic-bezier(0.45, 0, 0.55, 1) infinite;
        }
        .animate-loaderLetter {
          animation: loaderLetter 2.5s ease-in-out infinite;
        }
      `}</style>
    </div>
  );
};