Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F32E4606A31F
	for <alsa-devel@archiver.kernel.org>; Sun,  6 Dec 2026 13:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=detiL528
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 40C2B60350;
	Sun,  6 Dec 2026 14:31:05 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 40C2B60350
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796563876;
	bh=SOeHt9Sl+mO3VyMW0q1uOTPCnRUpQExviiv8bFzOWBA=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=detiL528zNw1i7IFndigQBZvwzrGDSp/aU6fh/foDRgCScxuW7IBg31D0Hz7AT9PF
	 V/OXDWj/8EJ9c1XAWBhPo9gYM9Vqk6iObWY/8cx//Oo10rpPGrC/IP/5kFiwXpuAEV
	 WJacaHszntDOwttEH2PoYFGmzOUm7LPzKe+TpTKM=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 464F3F8060D; Sun,  6 Dec 2026 14:30:45 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 7B530F80618;
	Sun,  6 Dec 2026 14:30:45 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C5A73F80604; Sun,  6 Dec 2026 14:30:38 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796563837;
	b=cRK+PkqMo7FfSPCnMTVkC5+18yHt6s4WZHCdZPJlvoYm6ykI75ASPk5uaUSr1qlH5Oep
	 rzkJwrMDqi33Y/sYnB157L0ZzM+j4YcNp55IQUNPZZDYCoyN7w/XyccRhfR/WltoZL9/+
	 PafL0WvnsZHFuSuVkO34lvSTa+VJHQmg9cenSp1C3CvEUR42hsQhZPKDaa7Kwi9jCG3Sw
	 u1US8l6XPz+EuOz6jZg6jGPxwOtHYhTUUZJzHFb+jmjBZy4WbmP+2+lLDJFAMfSKaktOX
	 5mKjDxSE6e0rQSIH9E7vZpX1nsAMG2XADkOFsS6A+up0Wmf3TF02xcJouJkdt2xqHcw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796563837;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=SOeHt9Sl+mO3VyMW0q1uOTPCnRUpQExviiv8bFzOWBA=;
	b=MEN5Gi+zUSLevv6CaDVtAhS8Vj4XEhWeX/jAl+g5yCn3rXFzxSZ61EbQEgKpQmUlzNfx
	 ugjbwEu9QtQiXVNdW9+snFsnCvw7xSVmsMM905iOqiRMe1VBt4494QuZ/o4eaNTyDYwRB
	 InwoE6FqGe+fe/eNafhLiiXjjQDxxShyLa9KaJc5xFps9dct2OMoculAacJ0qr1JMXGZg
	 /tzNfQSIxOIQwcwLamr/W9hQ26lUR4NwOGJSS4F8/aFqB6QMAOsFm4wi2S2GDNu1LcJQb
	 i+ySPagU8h74jg/kz0LACigkB/KtzTeGhQJJRbvuxq2EQUqL6VqVu9ojD7ZMgf6nQAA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id AF21AF80601
	for <alsa-devel@alsa-project.org>; Sun,  6 Dec 2026 14:30:36 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz AF21AF80601
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub issues - edited <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18eead4a7567b600-webhooks-bot@alsa-project.org>
In-Reply-To: <18eead4a75635200-webhooks-bot@alsa-project.org>
References: <18eead4a75635200-webhooks-bot@alsa-project.org>
Subject: USB-Audio: Aune Yuki (2fc6:f0b0) - hidden master PCM control left at
 -20 dB makes output quiet
Date: Sun,  6 Dec 2026 14:30:38 +0100 (CET)
Message-ID-Hash: SEFTPCPVYS6M6YMOYZIC6YHMWAMP34IV
X-Message-ID-Hash: SEFTPCPVYS6M6YMOYZIC6YHMWAMP34IV
X-MailFrom: github@alsa-project.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation;
 nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size;
 news-moderation; no-subject; digests; suspicious-header
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/SEFTPCPVYS6M6YMOYZIC6YHMWAMP34IV/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf issue #944 was edited from tesseraMonger:

### Device

- **aune YUKI USB DAC with Amp**, USB `2fc6:f0b0` (Comtrue), UAC2, `bcdDevice 78.00`
- Card id `Amp`, `USB-Audio - YUKI USB DAC with Amp`
- Not listed in `ucm2/USB-Audio/USB-Audio.conf`, so the generic fallback is used.

### Problem

The Feature Unit (id 3, source id 1) exposes **two** playback volume controls: a UAC master-channel control (`bmaControls(0)=0x0f`) and per-channel FL/FR controls (`bmaControls(1..2)=0x0c`).

```
/proc/asound/card0/usbmixer
  Unit: 3
    Control: name="PCM Playback Volume", index=1
    Info: id=3, control=2, cmask=0x0, channels=1, type="S16"
    Volume: min=-16256, max=0, dBmin=-6350, dBmax=0
  Unit: 3
    Control: name="PCM Playback Volume", index=0
    Info: id=3, control=2, cmask=0x3, channels=2, type="S16"
    Volume: min=-16256, max=0, dBmin=-6350, dBmax=0
  Unit: 3
    Control: name="PCM Playback Switch", index=0
    Info: id=3, control=1, cmask=0x0, channels=1, type="INV_BOOLEAN"
```

`index=1` / `cmask=0x0` is the master channel; `index=0` / `cmask=0x3` is the stereo control that PipeWire binds as the sink hardware volume.

The generic ALSA init default puts **both** controls at -20 dB:

```
$ amixer -c Amp cget numid=4      # PCM,1: 127 (0.00 dB)
$ alsactl init Amp
Found hardware: "USB-Audio" "USB Mixer" "USB2fc6:f0b0" "" ""
Hardware is initialized using a generic method
$ amixer -c Amp cget numid=4      # PCM,1: 87 (-20.00 dB)
$ amixer -c Amp cget numid=3      # PCM,0: 87,87 (-20.00 dB)
```

This comes from `/usr/share/alsa/init/default`:

```
ENV{pvolume}:="-20dB"
CTL{name}="Playback Volume",CTL{do_search}=="1", \
  CTL{write}!="$env{pvolume}",CTL{values}="$env{ppercent}"
```

Because the master control is also named `PCM Playback Volume`, it matches the same rule and gets the full -20 dB safety default instead of 0 dB. The same thing happens on first plug-in: udev `90-alsa-restore.rules` runs `alsactl restore`, which falls back to the generic init when no state file exists yet.

PipeWire/ACP then drives only `index=0`. A 100% desktop slider sets `PCM,0` to 0 dB but leaves `PCM,1` at -20 dB, so the output is permanently capped at -20 dB (0.1x amplitude, 1% of the power). Users hear a working but very quiet DAC; the same unit is fine on Windows.

### Suggested fix

A device profile for `2fc6:f0b0` that raises the master control on init, e.g. in `BootSequence`:

```
cset "name='PCM Playback Volume',index=1 100%"
```

while keeping `PlaybackMixerElem "PCM"` so PipeWire still uses `index=0` as the volume control. `Common/HeadphonesOnly` is close but does not touch the master control.

A generic alternative (would belong to alsa-lib) is to make `/usr/share/alsa/init/default` put a UAC master-channel control (`CTL{index}` > 0, `cmask 0`) at 0 dB, the same way it already avoids double attenuation when a control literally named `Master Playback Volume` exists.

### Workaround

```
amixer -c Amp sset 'PCM',1 100%
alsactl store
```

(or a udev/systemd hook that re-applies it whenever the card appears).

### Environment

- Arch Linux / Omarchy 4.6, kernel `7.3.6-11-omarchy`
- alsa-lib / alsa-ucm-conf `1.2.16.1`
- PipeWire `1.6.12`, WirePlumber `0.5.19`
- Full `alsa-info.sh --no-upload` output: https://gist.github.com/tesseraMonger/45b9a8cd0fcd5d8427b893875f1f9597

---
*AI disclosure: this issue was written with the help of an AI assistant and reviewed, verified and posted by a human on the real hardware.*

Issue URL     : https://github.com/alsa-project/alsa-ucm-conf/issues/944
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
