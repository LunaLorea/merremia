# Merremia Configuration

Here you can find the most importent options. A website with searchable options
is planned but untill then you can find them in [/nix](nix),
[/configuration](configuration) and [/modules](modules) respectively.

## Monitors

Currently the only global monitor option available is scale. Use "\*" as the
monitor name to apply option globally.

```nix
merremia.config.monitors = {
  "<output name>" = {
    scale = 1.0;
  };
};
```

## Styling

### Color Themes

Merremia follows the Base16 theming standard. You can find the native themes in
Base16 format [here](colorschemes).

The colorscheme is built as such:

```nix
merremia.config.colors = {
  colortheme = {
    background = {
      primary = "#140301";
      secondary = "#64120a";
      tertiary = "#fff2f1";
      selection = "#a1281c";
      highlight = "#d64436";
    };
    foreground = {
      primary = "#ff8f83";
      secondary = "#f86758";
      tertiary = "#ffbeb5";
    };
    accent = {
      orange = "#ff988d";
      yellow = "#ddba5c";
      green = "#98dc62";
      turquoise = "#67ea9c";
      aqua = "#67dce8";
      purple = "#98baff";
      pink = "#dd98ff";
      lightred = "#ff8ad8";
    };
  };
};
```

Import a color scheme that you already have in your nix config (eg.
Stylix/nix-colors) using the fromAttrs import function

```nix
merremia.config.colors = {
  colortheme = merremia.lib.importBase16.fromAttrs config.lib.stylix.colors; # Base16 Attrs
};
```

You can also import a Base16 file using the fromFile library function. If you
have the yaml code as a string use fromStr instead.

```nix
merremia.config.colors = {
  colortheme = merremia.lib.importBase16.fromFile <path>; # yaml file
};
```

Or choose a native color theme. Available themes are "merremia-dark" (default)
and "merremia-light".

```nix
merremia.config.colors = {
  colortheme = merremia.config.colors.themes."<theme name>";
};
```

For more details consult the options in [colors.nix](configuration/colors.nix)

## Modules

Merremia is composed of different modules which in turn have general and monitor
specific configs. The most important ones are listed here.

### Bar

Enable the bar module, default is **true**.

```nix
merremia.modules.bar.enable = true;
```

#### Clock

A string describing the way the clock and tooltip is displayed. Text inside {}
will be replaced according to
[QT Time formating documentation](https://doc.qt.io/qt-6/qml-qtqml-qt.html#formatDateTime-method).
No special characters inside {} allowed.

````nix
merremia.modules.bar.widgets.clock = {
    template = "{hh}:{mm}";
    tooltipTemplate = "Today is {dddd} {dd}.{MM}.{yy}";
};
    ```

#### Control Center

#### Profile Card

A string describing the way the profile greeter is displayed. Possible variables
are {user} and {hostname}.

```nix
merremia.modules.bar.widgets.controlCenter.widgets.profileCard.template = "{user}@{hostname}";
````

#### Global options

#### Auto Hide

Enable automatically hiding the bar and show it when touching the side the bar
is on. Defaults to false.

```nix
merremia.modules.bar.autoHide.enable = true;
```

Choose how long the bar lingers after moving off the bar, default is 200ms.

```nix
merremia.modules.bar.autoHide.timer = 500.0;
```

If you want the bar to take up window space, meaning pushing other applications
away when showing, enable this. Only applies if autoHide is set to true.
Defaults to false.

```nix
merremia.modules.bar.autoHide.takeupSpace = true;
```

#### Styling

The bar is split into three sections, left - center - right, which are composed
of the widgets diplayed inside them. You can change the background opacity of
the sections of the bar or the entire bar. Default is bar **opaque** and
sections **transparent**. This is usefull if you don't want a single continuous
bar.

```nix
merremia.modules.bar.style = {
  backgroundOpacity = {
    bar = 1.0;
    section = 0.0;
  };
};
```

You can also choose if you want the bar to be floating or not, default is
**false**.

```nix
merremia.modules.bar.style = {
  floating = false;
};
```

#### Monitor specific options

These options are specific to the monitor you specify, if you want to change
them globally, choose output name "\*". You can enable and set the position of
the bar here.

```nix
merremia.modules.bar.monitors = {
  "<output name>" = {
    enable = true;
    position = "top"; # Possible options are "top", "bottom".
  };
};
```

You can also choose which widgets to display in which section.

```nix
merremia.modules.bar.monitors = {
  "<output name>" = {
    widgets = {
      left = [
        "systemMonitor" # Shows system stats like cpu load and disk capacity
        "workspaces" # Currently only implemented for sway
      ];
      middle = [
        "clock"
      ];
      right = [
        "pomodoro" # Pomodoro timer
        "wifi" # Network status and access to wifi panel
        "bluetooth" # Bluetooth status and access to bluetooth panel
        "audio" # Volume status (scroll to change) and access to audio panel.
        "controlCenter" # Access to controll center
      ];
    };
  };
};
```

#### Widget Options

**Battery**

```nix
merremia.modules.bar.widgets.battery = {
    enable = true; # Enables the upower deamon needed for this widget to work. defaults to true.
    template = "{icon} {percent}%"; # Template string for the widget content.
    tooltipTemplate = "Charge: {percent}%\n{state}\nTime to {timeState}: {time}";
```

For a full list of supported variables see
[battery.nix](modules/bar/widgets/battery.nix).

#### Example bar config

```nix
merremia.modules.bar = {
  style.floating = true;
  monitors = {
    "*" = {
      enable = false;
    };
    "DP-1" = {
      position = "bottom";
      widgets = {
        left = ["clock" "systemMonitor"];
        middle = ["workspaces"];
      };
    };
  };
};
```
