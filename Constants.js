const Colors = {
  bg: "#1a1b26",
  bgStorm: "#24283b",
  fg: "#c0caf5",
  fgDark: "#a9b1d6",
  comment: "#565f89",
  blue: "#7aa2f7",
  cyan: "#7dcfff",
  green: "#9ece6a",
  magenta: "#bb9af7",
  purple: "#9d7cd8",
  orange: "#ff9e64",
  yellow: "#e0af68",
  red: "#f7768e",
  teal: "#1abc9c",

  border: "#14182b",

  bgHover: "#2a2b36",
  bgStormHover: "#343847",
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
  borderColor: Colors.bg
}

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
  focusedMargin: 10,
};

const System = {
  spacing: 10,
  Battery: {
    iconByPercentage: [
      {
        percent: 0.01,
        icon: "󱃍",
      },
      {
        percent: 0.1,
        icon: "󰁺",
      },
      {
        percent: 0.25,
        icon: "󰁻",
      },
      {
        percent: 0.5,
        icon: "󰁾",
      },
      {
        percent: 0.75,
        icon: "󰁿",
      },
      {
        percent: 0.95,
        icon: "󰂂",
      },
      {
        percent: 1,
        icon: "󰁹",
      },
    ],
    chargingIcon: "󰂄",
  },
  Network: {
    iconByStrength: [
      {
        strength: 0.1,
        icon: "󰤯",
      },
      {
        strength: 0.4,
        icon: "󰤟",
      },
      {
        strength: 0.7,
        icon: "󰤢",
      },
      {
        strength: 1,
        icon: "󰤨",
      },
    ],
    noInternetIcon: "󰤫",
    wifiOffIcon: "󰤮",
    airplaneIcon: "󰀝",
    cableIcon: "󰈁",
    searchingIcon: "",
  },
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

function roundToDecimal(number, place = 3) {
  const mult = 10 ** place;
  return Math.round(number * mult) / mult;
}
