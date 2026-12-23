Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B09606A31A
	for <alsa-devel@archiver.kernel.org>; Wed, 23 Dec 2026 07:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=NO+XR20n
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id B29CF601F7;
	Wed, 23 Dec 2026 08:20:01 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz B29CF601F7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798010411;
	bh=T8/OIv8GQ4oj8wHwunfGAj4HN47oTI7wJiHtsUQGvXo=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=NO+XR20n4RojtRN3L6F4s+Yfazl2l2pl0RCB4tDa/bSW1R5c3dqRJgEq3ukTOClbT
	 nLgr2CAdF7Acv2DmFkOwZJwVlYzAk8i4U+WLWDt5cOmEmanNDyXo7gRat18M3TEG4i
	 FRNsYds+S/84XbsWPQdqtrpdgkJepdYu2l7bkM+M=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id AEDE5F8061B; Wed, 23 Dec 2026 08:19:36 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 90066F80621;
	Wed, 23 Dec 2026 08:19:36 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 619D7F80549; Wed, 23 Dec 2026 08:19:30 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798010368;
	b=VmSRhb384X5mLGcpjBXSA/M47u0hgqsxupU9Or8l3R24JlkaL0e0K+eICGOnhY05QaP1
	 039Ud79/HoLU6uDTdGgfBy2AgX+pP1HpKLkXJTaKuFMuHOHML+NQ+OgVEjxuGUaz32/XV
	 NjFuIDExAp/+8qGyGrPrGe+OqDg6TX18RNDiJ3954c4EJHvpqbndusBTZsZ4m0VPumOsG
	 uUWJBQrtJ2t5wV0kFW9ZYd1hE124cS+r3Rb7Q5CzSh4idq0N3YftG3vHbfOSNkF/deyNu
	 m4CXtLdpj0VEKnVPCdKwbsL7XOoygftTwTBYs3AAahhMc6lVoEZiC1BWyfRJ8GNPEYQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798010368;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=T8/OIv8GQ4oj8wHwunfGAj4HN47oTI7wJiHtsUQGvXo=;
	b=IYD0gTLA+EGaChIyRu3gdmcrA2XXCp1QeLRdDmn2zO/qXC20rfouy83uTMCV2oU5RKOs
	 tNP7Io8Gprec8xuPCMrfLKtk4b0aXxVIQyYGZFeKE1g62ABuNr5dxL4bPimlpudrpl6ST
	 vHfyQN+1CZd3z5KdhiA1w4FF7V9Knl29sNLxTt3OG6rHs52jBtKYqb0O6soCo3A5Nyeyb
	 yN401nvHonH0TgbYXa4iePBLBHDQZ3Y9dBJmVGtvnF7g6nnxTqBgMs1kI3BKRavwLTuCR
	 VjPTWaw66buiNzcFbzXuIrosbaUc1L8lw3eb0wbGvZ4eUi9Np+3mgsYdq8f0CvOKtnA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 2EEBEF80424
	for <alsa-devel@alsa-project.org>; Wed, 23 Dec 2026 08:19:26 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 2EEBEF80424
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f3d0e6f287c400-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/971@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/971@alsa-project.org>
Subject: ucm2: Rockchip: add Cool Pi CM5 GenBook configuration
Date: Wed, 23 Dec 2026 08:19:30 +0100 (CET)
Message-ID-Hash: O5FIDC2RLPRAVW3OSY7IHPRK4LQ55KBK
X-Message-ID-Hash: O5FIDC2RLPRAVW3OSY7IHPRK4LQ55KBK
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/O5FIDC2RLPRAVW3OSY7IHPRK4LQ55KBK/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #971 was opened from PnutCN:

# Add ALSA UCM2 configuration for Cool Pi CM5 GenBook

## Summary

This PR adds a dedicated ALSA UCM2 configuration for the **Cool Pi CM5 GenBook**
laptop (Rockchip RK3588 + Everest ES8316 audio codec, GPIO-enabled stereo
speaker amplifier on `GPIO1_PA6`, and 3.5 mm headphone jack detection on
`GPIO1_PB5`):

- `ucm2/Rockchip/coolpi-genbook/coolpi-genbook.conf` (`Syntax 3`)
- `ucm2/Rockchip/coolpi-genbook/HiFi.conf`
- `ucm2/conf.d/simple-card/coolpi-genbook.conf` (symlink ->
  `../../Rockchip/coolpi-genbook/coolpi-genbook.conf`)

### Isolation from `Rockchip/rk3588-es8316`

The companion Linux devicetree patch replaces the inherited `audio-graph-card`
(`rk3588-es8316`) on Cool Pi CM5 GenBook with a dedicated `simple-audio-card`
using `simple-audio-card,name = "coolpi-genbook"` (`card` id `coolpigenbook`).
This completely isolates the laptop configuration from the shared
`ucm2/Rockchip/rk3588-es8316/` profile used by headless/SBC RK3588 boards,
which remains untouched.

## Design Decisions Verified on Hardware

1. **`Playback Polarity 'Normal'`**: Centered stereo phase comparison on the
   built-in speakers confirmed `'Normal'` is clearly louder and in-phase
   compared to `'R Invert'`.
2. **Three-layer speaker muting without `JackHWMute`**:
   - `BootSequence` sets `Speaker Switch` `off` first before configuring DAC,
     headphone, and ADC gains.
   - `SectionVerb.EnableSequence` runs `disdevall ""` and
     `SectionDevice."Headphones".EnableSequence` explicitly sets
     `Speaker Switch` `off`.
   - A live 2.5 s override probe while a 3.5 mm plug was inserted (temporarily
     forcing `Speaker Switch` `on`) drove the built-in speakers, proving the
     3.5 mm jack has **no mechanical speaker cutoff**.  Accordingly,
     `JackHWMute` is intentionally omitted per ALSA UCM guidelines; routing
     switches cleanly via `ConflictingDevice` and `JackControl "Headphones Jack"`.
3. **Unplugged default microphone routing (`Mic` vs `Headset`)**:
   - Live PipeWire 1.6.2 + WirePlumber testing revealed that giving `Headset`
     a higher `CapturePriority` without a `JackControl` caused unplugged
     sessions to default to `Headset Microphone` (`lin2-rin2`).
   - Following `ucm2/NXP/iMX8/Librem_5/HiFi.conf`, `Mic` (`lin1-rin1`) is set
     to `CapturePriority 200` (no `JackControl`) and `Headset` (`lin2-rin2`)
     is set to `CapturePriority 100` with `JackControl "Headphones Jack"`.

## Physical Hardware Verification

Tested on physical **Cool Pi CM5 GenBook (RK3588)** running Armbian Linux
`7.3.10-edge-rockchip64` with the companion Linux DTS overlay (`card0`:
`simple-card - coolpi-genbook`, `id=coolpigenbook`), `alsa-utils 1.2.15.2`,
PipeWire `1.6.2`, and WirePlumber:

| Check | Result | Observed Hardware Details |
| --- | --- | --- |
| Built-in speakers | PASS | Clean stereo playback, pop-free start/stop; `Playback Polarity 'Normal'` louder/in-phase vs `'R Invert'`; amp GPIO (`gpio-6` / `GPIO1_PA6`) transitions `out lo -> out hi -> out lo` after 5 s DAPM `pmdown_time`. |
| 3.5 mm jack detect & headphones | PASS | `GPIO_ACTIVE_HIGH` confirmed (`gpio-13` / `GPIO1_PB5` `in lo -> in hi -> in lo`, `Headphones Jack` `off -> on -> off`). Clean headphone playback with built-in speakers 100% silent (`gpio-6 out lo`). |
| 3.5 mm cutout probe | PASS (no HW cutoff) | 2.5 s forced `Speaker Switch=on` with plug inserted produced speaker output, confirming `JackHWMute` must remain omitted. |
| Internal mic (`MIC1`, `lin1-rin1`) | PASS | 5 s voice capture clear (`-19.6 dBFS` RMS, `-3.8 dBFS` voice peak after initial 200 ms ADC startup transient, mild noise floor). |
| Live PipeWire auto-switching | PASS | Unplugged defaults to `Speaker` + `Internal Microphone` (`Differential Mux = lin1-rin1`); plugging 3.5 mm switches sink to `Headphones` (`Speaker Switch=off`, `gpio-6 out lo`); unplugging restores `Speaker`. |
| `MIC2` 4-pole TRRS headset mic (`lin2-rin2`) | **UNTESTED** | Only a 3-pole TRS headphone (Sony WH-1000XM4 wired) was available during testing; 4-pole TRRS headset mic capture on `MIC2` has not yet been physically tested. |

### `alsa-info` Attachment Note

Sanitized hardware `/usr/sbin/alsa-info` output (`alsa-info` v0.5.3, all 37
controls of `coolpigenbook`) is attached below.  Note that this raw snapshot was
captured during the initial unplugged PipeWire run prior to applying the final
`Mic=200` / `Headset=100 + JackControl` fix (so `Differential Mux` reflects
`lin2-rin2` at snapshot time); the subsequent live PipeWire verification
confirmed `Internal Microphone` and `Differential Mux = lin1-rin1` with the
final configuration in this PR.

## Automated Validation

- `ucm-validator2` (`make -C alsa-tests/python/ucm-validator2 configs`):
  **0 errors, 0 warnings** across the full UCM2 tree (runs directly).
- `ucm-validator` v1 (`one` on `coolpi-genbook.conf` and `rk3588-es8316.conf`):
  **0 errors, 0 warnings** (runs directly).  Hardware emulation against
  `genbook-audio-v2-alsa-info-sanitized.txt` (via a lightweight offline
  compatibility wrapper for legacy `alsainfo.py`, which predates
  `alsa-info` v0.5.3 `ACPI SoundWire` / `Sysfs card info` sections and
  `Card sysdefault:0` headers) matched `conf.d/simple-card/coolpi-genbook.conf`
  with **0 errors, 0 warnings**; all 19 referenced mixer/card controls also
  verified directly against the 37 live card0 controls on DUT.
- `alsaucm 1.2.14`: offline `dump text` (with an offline container wrapper
  supplying `${CardId}` in the absence of `/proc/asound/cards`) verified all
  4 devices, priorities, `JackControl`, and absence of `JackHWMute`, and
  rejected both `ConflictingDevice` pairs; live DUT `alsaucm 1.2.15.2` and
  PipeWire `1.6.2` / WirePlumber checks passed directly on `hw:coolpigenbook`.
- `git apply --check` (forward and reverse) clean against `alsa-ucm-conf`
  commit `2d4b273c465d4976b1f17e93d49e063a96fbef0c` with symlink `mode 120000`
  intact and zero edits to `ucm2/Rockchip/rk3588-es8316/`.

## Companion Patch

- Linux DTS patch: `arm64: dts: rockchip: Add speaker amp and HP detect on Cool Pi CM5 GenBook` (to be linked once submitted to `linux-rockchip`).

## Tool-Assisted Development Disclosure

This PR was prepared, cross-reviewed, and verified using a heterogeneous
dual-model AI workflow alongside automated and human physical testing on real
Cool Pi CM5 GenBook hardware:

- **Antigravity CLI (Gemini Neon)**: UCM2 configuration authoring, offline
  `ucm-validator2` / `alsaucm` validation, non-physical automated HIL, live
  physical hardware verification, and PR package preparation.
- **OpenAI Codex (gpt-6.3-astra, medium)**: completed prior v2 independent
  adversarial UCM isolation review and non-physical HIL audit, plus final v3
  static & privacy cross-vendor sign-off review (PASS, 2026-12-23).


## Sanitized Hardware `alsa-info` Dump

<details>
<summary>Click to expand sanitized <code>/usr/sbin/alsa-info</code> output for Cool Pi CM5 GenBook (card0: coolpi-genbook)</summary>

```text
upload=true&script=true&cardinfo=
!!################################
!!ALSA Information Script v 0.5.3
!!################################

!!Script ran on: Wed Dec 23 05:02:30 UTC 2026


!!Linux Distribution
!!------------------

ARCH=arm64 INITRD_ARCH=arm64 ARCH=arm64 INITRD_ARCH=arm64 DISTRIB_ID=Ubuntu DISTRIB_DESCRIPTION="Ubuntu 26.04 LTS" NAME="Ubuntu" ID=ubuntu ID_LIKE=debian UBUNTU_CODENAME=resolute


!!DMI Information
!!---------------

Manufacturer:      
Product Name:      
Product Version:   
Firmware Version:  
System SKU:        
Board Vendor:      
Board Name:        


!!ACPI Device Status Information
!!---------------



!!ACPI SoundWire Device Status Information
!!---------------



!!Kernel Information
!!------------------

Kernel release:    #1 SMP PREEMPT Sat Dec 19 12:51:56 UTC 2026
Operating System:  GNU/Linux
Architecture:      aarch64
Processor:         unknown
SMP Enabled:       Yes


!!ALSA Version
!!------------

Driver version:     k7.3.10-edge-rockchip64
Library version:    
Utilities version:  1.2.15.2


!!Loaded ALSA modules
!!-------------------

snd_soc_simple_card (card 0)


!!Sound Servers on this system
!!----------------------------

PipeWire:
      Installed - Yes (/usr/bin/pipewire)
      Running - Yes

No sound servers found.


!!Soundcards recognised by ALSA
!!-----------------------------

 0 [coolpigenbook  ]: simple-card - coolpi-genbook
                      coolpi-genbook


!!PCI Soundcards installed in the system
!!--------------------------------------



!!Modprobe options (Sound related)
!!--------------------------------

snd_pcsp: index=-2
snd_atiixp_modem: index=-2
snd_intel8x0m: index=-2
snd_via82xx_modem: index=-2


!!Loaded sound module options
!!---------------------------

!!Module: snd_soc_simple_card
	* : 


!!Sysfs card info
!!---------------

!!Card: /sys/class/sound/card0
Driver: /sys/bus/platform/drivers/asoc-simple-card
Tree:


!!ALSA Device nodes
!!-----------------

crw-rw----+ 1 root audio 116,  0 Dec 23 12:52 /dev/snd/controlC0
crw-rw----+ 1 root audio 116, 24 Dec 23 12:52 /dev/snd/pcmC0D0c
crw-rw----+ 1 root audio 116, 16 Dec 23 12:52 /dev/snd/pcmC0D0p
crw-rw----+ 1 root audio 116,  1 Dec 23 12:52 /dev/snd/seq
crw-rw----+ 1 root audio 116, 33 Dec 23 12:52 /dev/snd/timer

/dev/snd/by-path:
total 0
drwxr-xr-x  2 root root  60 Dec 23 12:52 .
drwxr-xr-x  3 root root 160 Dec 23 12:52 ..
lrwxrwxrwx+ 1 root root  12 Dec 23 12:52 platform-es8316-sound -> ../controlC0


!!Aplay/Arecord output
!!--------------------

APLAY

**** List of PLAYBACK Hardware Devices ****
card 0: coolpigenbook [coolpi-genbook], device 0: fe470000.i2s-ES8316 HiFi ES8316 HiFi-0 [fe470000.i2s-ES8316 HiFi ES8316 HiFi-0]
  Subdevices: 1/1
  Subdevice #0: subdevice #0

ARECORD

**** List of CAPTURE Hardware Devices ****
card 0: coolpigenbook [coolpi-genbook], device 0: fe470000.i2s-ES8316 HiFi ES8316 HiFi-0 [fe470000.i2s-ES8316 HiFi ES8316 HiFi-0]
  Subdevices: 1/1
  Subdevice #0: subdevice #0

!!Amixer output
!!-------------

!!-------Mixer controls for card coolpigenbook

Card sysdefault:0 'coolpigenbook'/'coolpi-genbook'
  Mixer name	: ''
  Components	: ''
  Controls      : 37
  Simple ctrls  : 36
Simple mixer control 'Headphone',0
  Capabilities: pvolume
  Playback channels: Front Left - Front Right
  Limits: Playback 0 - 3
  Mono:
  Front Left: Playback 3 [100%] [0.00dB]
  Front Right: Playback 3 [100%] [0.00dB]
Simple mixer control 'Headphone Mixer',0
  Capabilities: volume
  Playback channels: Front Left - Front Right
  Capture channels: Front Left - Front Right
  Limits: 0 - 11
  Front Left: 0 [0%] [-12.00dB]
  Front Right: 0 [0%] [-12.00dB]
Simple mixer control 'Speaker',0
  Capabilities: pswitch pswitch-joined
  Playback channels: Mono
  Mono: Playback [on]
Simple mixer control 'Mic Boost',0
  Capabilities: pswitch pswitch-joined
  Playback channels: Mono
  Mono: Playback [on]
Simple mixer control 'Playback Polarity',0
  Capabilities: enum
  Items: 'Normal' 'R Invert' 'L Invert' 'L + R Invert'
  Item0: 'Normal'
Simple mixer control 'Capture Polarity',0
  Capabilities: enum
  Items: 'Normal' 'Invert'
  Item0: 'Normal'
Simple mixer control 'ADC',0
  Capabilities: cvolume cvolume-joined
  Capture channels: Mono
  Limits: Capture 0 - 192
  Mono: Capture 192 [100%] [0.00dB]
Simple mixer control 'ADC Double Fs',0
  Capabilities: pswitch pswitch-joined
  Playback channels: Mono
  Mono: Playback [off]
Simple mixer control 'ADC PGA Gain',0
  Capabilities: volume volume-joined
  Playback channels: Mono
  Capture channels: Mono
  Limits: 0 - 10
  Mono: 10 [100%] [24.00dB]
Simple mixer control 'ADC Soft Ramp',0
  Capabilities: pswitch pswitch-joined
  Playback channels: Mono
  Mono: Playback [on]
Simple mixer control 'ALC',0
  Capabilities: cswitch cswitch-joined
  Capture channels: Mono
  Mono: Capture [off]
Simple mixer control 'ALC Capture Attack Time',0
  Capabilities: volume volume-joined
  Playback channels: Mono
  Capture channels: Mono
  Limits: 0 - 10
  Mono: 2 [20%]
Simple mixer control 'ALC Capture Decay Time',0
  Capabilities: volume volume-joined
  Playback channels: Mono
  Capture channels: Mono
  Limits: 0 - 10
  Mono: 3 [30%]
Simple mixer control 'ALC Capture Hold Time',0
  Capabilities: volume volume-joined
  Playback channels: Mono
  Capture channels: Mono
  Limits: 0 - 10
  Mono: 0 [0%]
Simple mixer control 'ALC Capture Max',0
  Capabilities: volume volume-joined
  Playback channels: Mono
  Capture channels: Mono
  Limits: 0 - 28
  Mono: 28 [100%] [35.50dB]
Simple mixer control 'ALC Capture Min',0
  Capabilities: volume volume-joined
  Playback channels: Mono
  Capture channels: Mono
  Limits: 0 - 28
  Mono: 0 [0%] [-12.00dB]
Simple mixer control 'ALC Capture Noise Gate',0
  Capabilities: pswitch pswitch-joined
  Playback channels: Mono
  Mono: Playback [off]
Simple mixer control 'ALC Capture Noise Gate Threshold',0
  Capabilities: volume volume-joined
  Playback channels: Mono
  Capture channels: Mono
  Limits: 0 - 31
  Mono: 0 [0%]
Simple mixer control 'ALC Capture Noise Gate Type',0
  Capabilities: enum
  Items: 'Constant PGA Gain' 'Mute ADC Output'
  Item0: 'Constant PGA Gain'
Simple mixer control 'ALC Capture Target',0
  Capabilities: volume volume-joined
  Playback channels: Mono
  Capture channels: Mono
  Limits: 0 - 11
  Mono: 11 [100%] [-1.50dB]
Simple mixer control 'DAC',0
  Capabilities: pvolume
  Playback channels: Front Left - Front Right
  Limits: Playback 0 - 192
  Mono:
  Front Left: Playback 169 [88%] [-11.50dB]
  Front Right: Playback 169 [88%] [-11.50dB]
Simple mixer control 'DAC Double Fs',0
  Capabilities: pswitch pswitch-joined
  Playback channels: Mono
  Mono: Playback [off]
Simple mixer control 'DAC Mono Mix',0
  Capabilities: pswitch pswitch-joined
  Playback channels: Mono
  Mono: Playback [off]
Simple mixer control 'DAC Notch Filter',0
  Capabilities: pswitch pswitch-joined
  Playback channels: Mono
  Mono: Playback [off]
Simple mixer control 'DAC Soft Ramp',0
  Capabilities: pswitch pswitch-joined
  Playback channels: Mono
  Mono: Playback [off]
Simple mixer control 'DAC Soft Ramp Rate',0
  Capabilities: volume volume-joined
  Playback channels: Mono
  Capture channels: Mono
  Limits: 0 - 3
  Mono: 0 [0%]
Simple mixer control 'DAC Source Mux',0
  Capabilities: enum
  Items: 'LDATA TO LDAC, RDATA TO RDAC' 'LDATA TO LDAC, LDATA TO RDAC' 'RDATA TO LDAC, RDATA TO RDAC' 'RDATA TO LDAC, LDATA TO RDAC'
  Item0: 'LDATA TO LDAC, RDATA TO RDAC'
Simple mixer control 'DAC Stereo Enhancement',0
  Capabilities: volume volume-joined
  Playback channels: Mono
  Capture channels: Mono
  Limits: 0 - 7
  Mono: 0 [0%]
Simple mixer control 'Differential Mux',0
  Capabilities: enum
  Items: 'lin1-rin1' 'lin2-rin2' 'lin1-rin1 with 20db Boost' 'lin2-rin2 with 20db Boost'
  Item0: 'lin2-rin2'
Simple mixer control 'Digital Mic Mux',0
  Capabilities: enum
  Items: 'dmic disable' 'dmic data at high level' 'dmic data at low level'
  Item0: 'dmic disable'
Simple mixer control 'Left Headphone Mixer LLIN',0
  Capabilities: pswitch pswitch-joined
  Playback channels: Mono
  Mono: Playback [off]
Simple mixer control 'Left Headphone Mixer Left DAC',0
  Capabilities: pswitch pswitch-joined
  Playback channels: Mono
  Mono: Playback [on]
Simple mixer control 'Left Headphone Mux',0
  Capabilities: enum
  Items: 'lin1-rin1' 'lin2-rin2' 'lin-rin with Boost' 'lin-rin with Boost and PGA'
  Item0: 'lin1-rin1'
Simple mixer control 'Right Headphone Mixer RLIN',0
  Capabilities: pswitch pswitch-joined
  Playback channels: Mono
  Mono: Playback [off]
Simple mixer control 'Right Headphone Mixer Right DAC',0
  Capabilities: pswitch pswitch-joined
  Playback channels: Mono
  Mono: Playback [on]
Simple mixer control 'Right Headphone Mux',0
  Capabilities: enum
  Items: 'lin1-rin1' 'lin2-rin2' 'lin-rin with Boost' 'lin-rin with Boost and PGA'
  Item0: 'lin1-rin1'


!!Alsactl output
!!--------------

--startcollapse--
state.coolpigenbook {
	control.1 {
		iface CARD
		name 'Headphones Jack'
		value false
		comment {
			access read
			type BOOLEAN
			count 1
		}
	}
	control.2 {
		iface MIXER
		name 'Headphone Playback Volume'
		value.0 3
		value.1 3
		comment {
			access 'read write'
			type INTEGER
			count 2
			range '0 - 3'
			dbmin -4800
			dbmax 0
			dbvalue.0 0
			dbvalue.1 0
		}
	}
	control.3 {
		iface MIXER
		name 'Headphone Mixer Volume'
		value.0 0
		value.1 0
		comment {
			access 'read write'
			type INTEGER
			count 2
			range '0 - 11'
			dbmin -1200
			dbmax 0
			dbvalue.0 -1200
			dbvalue.1 -1200
		}
	}
	control.4 {
		iface MIXER
		name 'Playback Polarity'
		value Normal
		comment {
			access 'read write'
			type ENUMERATED
			count 1
			item.0 Normal
			item.1 'R Invert'
			item.2 'L Invert'
			item.3 'L + R Invert'
		}
	}
	control.5 {
		iface MIXER
		name 'DAC Playback Volume'
		value.0 169
		value.1 169
		comment {
			access 'read write'
			type INTEGER
			count 2
			range '0 - 192'
			dbmin -9999999
			dbmax 0
			dbvalue.0 -1150
			dbvalue.1 -1150
		}
	}
	control.6 {
		iface MIXER
		name 'DAC Soft Ramp Switch'
		value false
		comment {
			access 'read write'
			type BOOLEAN
			count 1
		}
	}
	control.7 {
		iface MIXER
		name 'DAC Soft Ramp Rate'
		value 0
		comment {
			access 'read write'
			type INTEGER
			count 1
			range '0 - 3'
		}
	}
	control.8 {
		iface MIXER
		name 'DAC Notch Filter Switch'
		value false
		comment {
			access 'read write'
			type BOOLEAN
			count 1
		}
	}
	control.9 {
		iface MIXER
		name 'DAC Double Fs Switch'
		value false
		comment {
			access 'read write'
			type BOOLEAN
			count 1
		}
	}
	control.10 {
		iface MIXER
		name 'DAC Stereo Enhancement'
		value 0
		comment {
			access 'read write'
			type INTEGER
			count 1
			range '0 - 7'
		}
	}
	control.11 {
		iface MIXER
		name 'DAC Mono Mix Switch'
		value false
		comment {
			access 'read write'
			type BOOLEAN
			count 1
		}
	}
	control.12 {
		iface MIXER
		name 'Capture Polarity'
		value Normal
		comment {
			access 'read write'
			type ENUMERATED
			count 1
			item.0 Normal
			item.1 Invert
		}
	}
	control.13 {
		iface MIXER
		name 'Mic Boost Switch'
		value true
		comment {
			access 'read write'
			type BOOLEAN
			count 1
		}
	}
	control.14 {
		iface MIXER
		name 'ADC Capture Volume'
		value 192
		comment {
			access 'read write'
			type INTEGER
			count 1
			range '0 - 192'
			dbmin -9999999
			dbmax 0
			dbvalue.0 0
		}
	}
	control.15 {
		iface MIXER
		name 'ADC PGA Gain Volume'
		value 10
		comment {
			access 'read write'
			type INTEGER
			count 1
			range '0 - 10'
			dbmin -350
			dbmax 2400
			dbvalue.0 2400
		}
	}
	control.16 {
		iface MIXER
		name 'ADC Soft Ramp Switch'
		value true
		comment {
			access 'read write'
			type BOOLEAN
			count 1
		}
	}
	control.17 {
		iface MIXER
		name 'ADC Double Fs Switch'
		value false
		comment {
			access 'read write'
			type BOOLEAN
			count 1
		}
	}
	control.18 {
		iface MIXER
		name 'ALC Capture Switch'
		value false
		comment {
			access 'read write'
			type BOOLEAN
			count 1
		}
	}
	control.19 {
		iface MIXER
		name 'ALC Capture Max Volume'
		value 28
		comment {
			access 'read write'
			type INTEGER
			count 1
			range '0 - 28'
			dbmin -650
			dbmax 3550
			dbvalue.0 3550
		}
	}
	control.20 {
		iface MIXER
		name 'ALC Capture Min Volume'
		value 0
		comment {
			access 'read write'
			type INTEGER
			count 1
			range '0 - 28'
			dbmin -1200
			dbmax 3000
			dbvalue.0 -1200
		}
	}
	control.21 {
		iface MIXER
		name 'ALC Capture Target Volume'
		value 11
		comment {
			access 'read write'
			type INTEGER
			count 1
			range '0 - 11'
			dbmin -1650
			dbmax -150
			dbvalue.0 -150
		}
	}
	control.22 {
		iface MIXER
		name 'ALC Capture Hold Time'
		value 0
		comment {
			access 'read write'
			type INTEGER
			count 1
			range '0 - 10'
		}
	}
	control.23 {
		iface MIXER
		name 'ALC Capture Decay Time'
		value 3
		comment {
			access 'read write'
			type INTEGER
			count 1
			range '0 - 10'
		}
	}
	control.24 {
		iface MIXER
		name 'ALC Capture Attack Time'
		value 2
		comment {
			access 'read write'
			type INTEGER
			count 1
			range '0 - 10'
		}
	}
	control.25 {
		iface MIXER
		name 'ALC Capture Noise Gate Switch'
		value false
		comment {
			access 'read write'
			type BOOLEAN
			count 1
		}
	}
	control.26 {
		iface MIXER
		name 'ALC Capture Noise Gate Threshold'
		value 0
		comment {
			access 'read write'
			type INTEGER
			count 1
			range '0 - 31'
		}
	}
	control.27 {
		iface MIXER
		name 'ALC Capture Noise Gate Type'
		value 'Constant PGA Gain'
		comment {
			access 'read write'
			type ENUMERATED
			count 1
			item.0 'Constant PGA Gain'
			item.1 'Mute ADC Output'
		}
	}
	control.28 {
		iface MIXER
		name 'Speaker Switch'
		value true
		comment {
			access 'read write'
			type BOOLEAN
			count 1
		}
	}
	control.29 {
		iface MIXER
		name 'Differential Mux'
		value lin2-rin2
		comment {
			access 'read write'
			type ENUMERATED
			count 1
			item.0 lin1-rin1
			item.1 lin2-rin2
			item.2 'lin1-rin1 with 20db Boost'
			item.3 'lin2-rin2 with 20db Boost'
		}
	}
	control.30 {
		iface MIXER
		name 'Digital Mic Mux'
		value 'dmic disable'
		comment {
			access 'read write'
			type ENUMERATED
			count 1
			item.0 'dmic disable'
			item.1 'dmic data at high level'
			item.2 'dmic data at low level'
		}
	}
	control.31 {
		iface MIXER
		name 'DAC Source Mux'
		value 'LDATA TO LDAC, RDATA TO RDAC'
		comment {
			access 'read write'
			type ENUMERATED
			count 1
			item.0 'LDATA TO LDAC, RDATA TO RDAC'
			item.1 'LDATA TO LDAC, LDATA TO RDAC'
			item.2 'RDATA TO LDAC, RDATA TO RDAC'
			item.3 'RDATA TO LDAC, LDATA TO RDAC'
		}
	}
	control.32 {
		iface MIXER
		name 'Left Headphone Mux'
		value lin1-rin1
		comment {
			access 'read write'
			type ENUMERATED
			count 1
			item.0 lin1-rin1
			item.1 lin2-rin2
			item.2 'lin-rin with Boost'
			item.3 'lin-rin with Boost and PGA'
		}
	}
	control.33 {
		iface MIXER
		name 'Right Headphone Mux'
		value lin1-rin1
		comment {
			access 'read write'
			type ENUMERATED
			count 1
			item.0 lin1-rin1
			item.1 lin2-rin2
			item.2 'lin-rin with Boost'
			item.3 'lin-rin with Boost and PGA'
		}
	}
	control.34 {
		iface MIXER
		name 'Left Headphone Mixer LLIN Switch'
		value false
		comment {
			access 'read write'
			type BOOLEAN
			count 1
		}
	}
	control.35 {
		iface MIXER
		name 'Left Headphone Mixer Left DAC Switch'
		value true
		comment {
			access 'read write'
			type BOOLEAN
			count 1
		}
	}
	control.36 {
		iface MIXER
		name 'Right Headphone Mixer RLIN Switch'
		value false
		comment {
			access 'read write'
			type BOOLEAN
			count 1
		}
	}
	control.37 {
		iface MIXER
		name 'Right Headphone Mixer Right DAC Switch'
		value true
		comment {
			access 'read write'
			type BOOLEAN
			count 1
		}
	}
}
--endcollapse--


!!All Loaded Modules
!!------------------

842_compress
842_decompress
af_alg
algif_hash
algif_skcipher
analogix_dp
autofs4
binfmt_misc
bluetooth
bnep
btbcm
btintel
btmtk
btrfs
btrtl
btusb
cec
cfg80211
cw2015_battery
display_connector
drm_display_helper
drm_dp_aux_bus
drm_exec
drm_gpuvm
drm_shmem_helper
drm_sysfb_helper
dw_dp
dw_hdmi
dw_hdmi_qp
dw_mipi_dsi
dw_mipi_dsi2
gpio_charger
gpu_sched
hantro_vpu
hid_multitouch
i2c_hid
i2c_hid_of
inet_diag
inno_hdmi
joydev
libarc4
libblake2b
lz4hc_compress
mac80211
mc
nf_conntrack
nf_defrag_ipv4
nf_defrag_ipv6
nf_nat
nf_tables
nft_chain_nat
nft_compat
panel_edp
panthor
phy_rockchip_samsung_hdptx
phy_rockchip_snps_pcie3
pwm_bl
raid6_pq
rfcomm
rfkill
rk805_pwrkey
rng_core
rockchip_rga
rockchip_rng
rockchip_vdec
rockchipdrm
rtc_hym8563
rtw89_8852b
rtw89_8852b_common
rtw89_8852be
rtw89_core
rtw89_pci
sch_fq_codel
simpledrm
snd_seq
snd_seq_device
snd_seq_dummy
snd_soc_es8316
snd_soc_simple_amplifier
snd_soc_simple_card
snd_soc_simple_card_utils
spi_rockchip_sfc
sunrpc
tcp_diag
tun
udp_diag
uvc
uvcvideo
v4l2_h264
v4l2_jpeg
v4l2_mem2mem
v4l2_vp9
videobuf2_common
videobuf2_dma_contig
videobuf2_dma_sg
videobuf2_memops
videobuf2_v4l2
videobuf2_vmalloc
videodev
x_tables
xor
xt_MASQUERADE
xt_connmark
xt_conntrack
xt_mark
xt_tcpudp
zram


!!ALSA/HDA dmesg
!!--------------

[    0.110987] /vop@fdd90000: Fixed dependency cycle(s) with /hdmi@fde80000
[    0.117352] /i2s@fe470000: Fixed dependency cycle(s) with /i2c@fec90000/audio-codec@10
[    0.117365] /i2c@fec90000/audio-codec@10: Fixed dependency cycle(s) with /i2s@fe470000
[    0.126816] rockchip-gpio fd8a0000.gpio: probed /pinctrl/gpio@fd8a0000
--
[    1.863537] PM: genpd: Disabling unused power domains
[    1.863588] ALSA device list:
[    1.863594]   No soundcards found.
[    1.885192] ehci-platform fc880000.usb: USB 2.0 started, EHCI 1.00
--
[    2.994746] rockchip-drm display-subsystem: bound fded0000.edp (ops 0xffffd59159537988)
[    2.996277] dwhdmiqp-rockchip fde80000.hdmi: registered DesignWare HDMI QP I2C bus driver
[    2.997979] rockchip-drm display-subsystem: bound fde80000.hdmi (ops 0xffffd591595390e0)
--
[    6.519753] systemd[1]: Started systemd-rfkill.service - Load/Save RF Kill Switch Status.
[    6.522396] input: coolpi-genbook Headphones as /devices/platform/es8316-sound/sound/card0/input14
[    6.547627] systemd[1]: fake-hwclock-load.service: Deactivated successfully.


!!Packages installed
!!--------------------

ii  alsa-ucm-conf                               1.2.15.3-1ubuntu1.7                                   all          ALSA Use Case Manager configuration files
ii  alsa-utils                                  1.2.15.2-1ubuntu1                                     arm64        Utilities for configuring and using ALSA
```

</details>

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/971
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/971.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
