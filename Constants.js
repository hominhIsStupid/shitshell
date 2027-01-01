const Colors = {
  bg: "#1a1b26",
  bgHover: "#2a2b36",

  bgStorm: "#24283b",
  bgStormHover: "#343847",

  fg: "#c0caf5",
  fgDark: "#a9b1d6",

  comment: "#565f89",

  blue: "#7aa2f7",
  blueHover: "#8ab2ff",

  cyan: "#7dcfff",

  green: "#9ece6a",
  greenHover: "#aede7a",

  magenta: "#bb9af7",

  purple: "#9d7cd8",
  purpleHover: "#ad8ce8",

  orange: "#ff9e64",

  yellow: "#e0af68",

  red: "#f7768e",

  teal: "#1abc9c",

  border: "#14182b",
};

const Font = {
  family: "Jetbrains Mono Nerd",
  size: 10,
  color: Colors.fg,
};

const InputField = {
  bg: Colors.bgStorm,
  textColor: Colors.fg,
  placeholderColor: Colors.fgDark,
  radius: 5,
  borderWidth: 2,
  borderColor: Colors.bg,
  passwordShowIcon: "󰛐",
  passwordHideIcon: "󰛑"
};

const Bar = {
  gap: 5,
};

const Clock = {
  format: "hh:mm:ss ddd, d MMM",
};

const Popup = {
  radius: 5,
  margin: 5,
};

const Widget = {
  color: Colors.bgStorm,
  radius: 5,
  margin: 5,
};

const Menu = {
  color: Colors.bgStorm,
  radius: 5,
  margin: 5,
  borderColor: Colors.border,
  borderWidth: 2,
};

const Workspaces = {
  radius: 10,
  focusedMargin: 15,
};

const Battery = {
  iconList: [
    {
      value: 0.01,
      icon: "󱃍",
    },
    {
      value: 0.1,
      icon: "󰁺",
    },
    {
      value: 0.25,
      icon: "󰁻",
    },
    {
      value: 0.5,
      icon: "󰁾",
    },
    {
      value: 0.75,
      icon: "󰁿",
    },
    {
      value: 0.95,
      icon: "󰂂",
    },
    {
      value: 1,
      icon: "󰁹",
    },
  ],
  chargingIcon: "󰂄",
};

const Network = {
  menuWidth: 300,
  iconList: [
    {
      value: 0.25,
      icon: "󰤯",
    },
    {
      value: 0.5,
      icon: "󰤟",
    },
    {
      value: 0.75,
      icon: "󰤢",
    },
    {
      value: 1,
      icon: "󰤨",
    },
  ],
  noInternetIcon: "󰤫",
  wifiOffIcon: "󰤮",
  airplaneIcon: "󰀝",
  cableIcon: "󰈁",
  searchingIcon: "",
};

const Audio = {
  disableMuteOnVolumeChange: true,
  extraVolumeLimit: 1.5,
  iconList: [
    {
      value: 0.3,
      icon: "󰕿",
    },
    {
      value: 0.65,
      icon: "󰖀",
    },
    {
      value: Infinity,
      icon: "󰕾",
    },
  ],
  muteIcon: "󰝟",
  offIcon: "󰖁",
  volumeIncreasePerScrool: 0.05,
  volumeScroolbarColor: Colors.blue,
  extraScroolbarColor: Colors.yellow,
  mutedScroolbarColor: Colors.red,
};

const System = {
  spacing: 3,
};

const Notification = {
  maxNotifyCount: 50,
  widgetIcon: "󰂚",
  badgeIcon: "󱅫",
  dismissPopupIcon: "󰩺",
  deleteSelectedIcon: "󰩺",
  deleteAllIcon: "󰩺",
};

const Tray = {
  trayWidth: 300,
  iconSize: 19,
};

const Brightness = {
  updateRate: 100, // By milisecond
  brightnessChangePerScrool: 0.05,
  iconList: [ // This is by percentage
    {
      value: 0.14,
      icon: "󰃚",
    },
    {
      value: 0.29,
      icon: "󰃛",
    },
    {
      value: 0.43,
      icon: "󰃜",
    },
    {
      value: 0.57,
      icon: "󰃝",
    },
    {
      value: 0.71,
      icon: "󰃞",
    },
    {
      value: 0.86,
      icon: "󰃟",
    },
    {
      value: 1,
      icon: "󰃠",
    },
  ],
};

function formatTime(seconds) {
  const hour = Math.floor(seconds / 3600);
  const minute = Math.floor((seconds - hour * 3600) / 60);
  const second = seconds - hour * 3600 - minute * 60;
  let format = "";
  if (hour) format += `${hour}h `;
  if (minute) format += `${minute}m `;
  return `${format}${second}s`;
}

function getPercent(number) {
  const n = Number(number);
  if (!Number.isFinite(n) || Number.isNaN(number)) return n;
  return Number.parseInt(n.toFixed(2) * 100);
}

function clamp(number, lower, upper) {
  return Math.max(Math.min(number, upper), lower);
}

function wrapWord(text, length) {
  // Idk how to force the word to wrap in qml but I like the "-" connecting long word
  if (!Number.isInteger(length) || length < 2) return text;

  const lines = [];
  let line = "";

  for (let word of String(text).split(" ")) {
    while (word.length > length) {
      if (line) {
        lines.push(line);
        line = "";
      }
      lines.push(word.slice(0, length - 1) + "-");
      word = word.slice(length - 1);
    }

    if (!line) {
      line = word;
    } else if (line.length + 1 + word.length <= length) {
      line += " " + word;
    } else {
      lines.push(line);
      line = word;
    }
  }

  if (line) lines.push(line);
  return lines.join("\n");
}

function getIconFromValue(value, iconList) {
  if (Number.isNaN(value)) return "";
  if (!Array.isArray(iconList)) return "";

  for (const pair of iconList) {
    if (!pair?.icon || !pair?.value) continue;
    if (Number.isNaN(pair.value)) continue;
    if (value <= pair.value) return pair.icon;
  }

  return "";
}
