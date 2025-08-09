---
title: "User support"
---

Debian support is offered by a group of volunteers. If this community-driven support doesn't fulfil your needs and you can't find the answer in our [documentation](doc/), you may hire a [consultant](consultants/) to answer your questions or to maintain or add additional functionality to your Debian system.

## IRC (real time Support) {#irc}

[IRC](http://www.irchelp.org/) (Internet Relay Chat) is a great way to chat with people from all over the world in real time. It's a text-based chat system for instant messaging. On IRC you can enter chat rooms (so-called channels) or you can directly chat with individual persons via private messages.

IRC channels dedicated to Debian can be found on [OFTC](https://www.oftc.net/). For a full list of Debian channels, please refer to our [Wiki](https://wiki.debian.org/IRC). You can also use a [search engine](https://netsplit.de/channels/index.en.php?net=oftc&chat=debian) to check for Debian-related channels.

### IRC Clients

To connect to the IRC network, you can either use OFTC's [WebChat](https://www.oftc.net/WebChat/) in your preferred web browser or install a client on your computer. There are lots of different clients out there, some with a graphical interface, some for the console. Some popular IRC clients have been packaged for Debian, for example:

- [irssi](https://packages.debian.org/stable/net/irssi) (text mode)
- [WeeChat](https://packages.debian.org/stable/net/weechat-curses) (text mode)
- [HexChat (GTK)](https://packages.debian.org/stable/net/hexchat)
- [Konversation](https://packages.debian.org/stable/net/konversation) (KDE)

The Debian Wiki offers a more comprehensive [list of IRC clients](https://wiki.debian.org/IrcClients) which are available as Debian packages.

### Connect to the Network

Once you have the client installed, you need to tell it to connect
to the server. In most clients, you can do that by typing:

```
/server irc.debian.org
```

The hostname irc.debian.org is an alias for irc.oftc.net. In some clients (such as irssi) you will need to type this instead:

```
/connect irc.debian.org
```

<!-- Note to translators:
You might want to insert here a paragraph stating which IRC channel is available
for user support in your language and pointing to the English IRC channel.
Once you are connected, join channel `#debian-foo` by typing
/join #debian
for support in your language.
For support in English, read on -->

### Join a Channel

Once you are connected, join channel `#debian` by typing this command:

```
/join #debian
```

Note: graphical clients like HexChat or Konversation often have a button
or a menu entry for connecting to servers and joining channels.

[Read our IRC FAQ](https://wiki.debian.org/DebianIRC)

## Mailing Lists {#mail_lists}

More than thousand active [developers](intro/people.en.html#devcont) spread around the world work on Debian in their spare timeand in their own timezones. Therefore we communicate primarily through e-mail. Similarly, most of the conversation between Debian developers and users happens on different [mailing lists](MailingLists/):

<!-- Note to translators:
You might want to adapt the following paragraph, stating which list
is available for user support in your language instead of English. -->

- For user support in English, please contact the [debian-user](https://lists.debian.org/debian-user/) mailing list.
- For user support in other languages, please check the [index](https://lists.debian.org/users.html) of other user mailing lists.

You can browse our [mailing list archive](https://lists.debian.org/) or [search](https://lists.debian.org/search.html) the archives without the need to be subscribed.

Of course, there are plenty of other mailing lists, dedicated to some aspect of the Linux ecosystem and not Debian-specific. Please use your favorite search engine to find the most suitable list for your purpose.

## Usenet Newsgroups {#usenet}

A lot of our [mailing lists](#mail_lists) can be browsed as newsgroups, in the `linux.debian.*` hierarchy.

## Debian User Forums {#forums}

<!-- Note to translators:
If there is a specific Debian forum for your language you might want to
insert here a paragraph stating which list is available for user support
in your language and pointing to the English forums.
[someforum](http://someforum.example.org/) is a web portal
on which you can use your language to discuss Debian-related topics,
submit questions about Debian, and have them answered by other users.

[Debian User Forums](https://forums.debian.net) is a web portal
on which you can use the English language to discuss Debian-related topics,
submit questions about Debian, and have them answered by other users. -->

[Debian User Forums](https://forums.debian.net) is a web portal 
where thousands of other users discuss Debian-related topics, ask questions,
and help each other by answering them. You can read all boards without
having to register. If you want to participate in the discussion and publish
your own postings, please register and log in.

## How to contact Package Maintainers {#maintainers}

Basically, there are two common ways to get in touch with a maintainer of a Debian package:

- If you'd like to report a bug, simply file a [bug report](Bugs/Reporting); the maintainer automatically receives a copy of your bug report.
- If you simply want to send an email to the maintainer, use the special mail aliases set up for each package:  
  <*package_name*>@packages.debian.org

## Bug Tracking System {#bts}

The Debian distribution has its own [bug tracker](Bugs/) with bugs reported by users and developers. Every bug has a unique number and is kept on file until it is marked as resolved. There are two different ways to report a bug:

- The recommended way is to use the Debian package *reportbug*.
- Alternatively, you can send an email as described on this [page](Bugs/Reporting).

## Known Problems {#release}

Limitations and severe problems of the current stable distribution
(if any) are described on [the release page](releases/stable/).

Please pay particular attention to the [release
notes](releases/stable/releasenotes) and the [errata](releases/stable/errata).