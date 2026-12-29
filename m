Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AABF5606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:38:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=WZmdoNLa;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ayVYz2Vz
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 0F99760296;
	Wed, 30 Dec 2026 17:38:37 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 0F99760296
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648722;
	bh=DWjPvQ8gXGv2FFR9Xv5mDYBAWQ67m9zf0dP6DaQpYu4=;
	h=From:Date:Subject:To:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=WZmdoNLaVlfCOpWM8GY2+l2JyHxbgC9u1aGxI61rFDLGNofVRJZ2HySJ4lAmPDUl1
	 OCpCxCIq2qsb15+Zp0j0ztsT/86MaNNNkCqo2hRZ1RIR+QliUteu4qrOXB5dLibHXQ
	 CScdixmmAAqGTmeedqHuUT8QAf9m2oCz2z9ZJyEk=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id CD957F897B4; Wed, 30 Dec 2026 17:32:44 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 96582F897B4;
	Wed, 30 Dec 2026 17:32:44 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id AD185F805B5; Tue, 29 Dec 2026 16:27:59 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1798558078;
	b=lbPr7oPkC2AA+qQjZu1UhnIRfGqHF7QzTANYDwWPvALpJUI6h5FiEvAqRcN6Qhw5mroj
	 TQw19dQwSrL3GISI5jhroJQOYSaEvzr78v4edhdejdla0ZaRQy3/qnbVwvNJTHsbk7Vau
	 HoF+WY5LELF+7u6Icr2NcFZbSsNKdHSBvaG6Lrj2PjXJGOc4rgup8js5EOBZIRkRhF70v
	 +XnZcqVirDfIzWYtsM2T7uqOfwdu8y9WI94qQwv+jHkch901oLI8H1guEJa+PxKxmPmE9
	 FKas96Nm+SVZvNlL+qrIM61EfXYbVBwXOEUm3HGHzMtAkI7dAmBqKZCwSaV9Lr4gz6w==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798558078;
	h=DKIM-Signature:MIME-Version:From:Date:Message-ID:Subject:To;
	bh=DWjPvQ8gXGv2FFR9Xv5mDYBAWQ67m9zf0dP6DaQpYu4=;
	b=pRitQFMIJVdljT297O7l7VvUwSlafSdBiz1hrYnqye10d7Dt5fezf0rluyV7RPX7YD13
	 2gio5snq+kAtIUhHyzEPAo4saWKq8ckuleVok1lPHoqntHMZ+Hf8rg2+aI8PFUkylZz8i
	 f97isTHa0GI9hbsj8W121VBoDg/3R3oIZJQOwjiKr3TWafmeOvy6HgOLSiKZpanNyK4ND
	 IxGqX6w7Y1WoRsdRGxjvJakZQVC3BYdP0l/6SgoXKQElqIj/oU6snYhDwlX2hUJIAtHaH
	 j4d0kVde/iFV9ARNhNxSKPukIQt/MmcPEfUlQqDT+G5INgsHUYGOosCQExkZvIJEdjg==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=ayVYz2Vz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com
 [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id DA199F80169
	for <alsa-devel@alsa-project.org>; Tue, 29 Dec 2026 16:27:57 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz DA199F80169
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=ayVYz2Vz
Received: by mail-qk1-f179.google.com with SMTP id
 af79cd13be357-95302c86c24so790310185a.0
        for <alsa-devel@alsa-project.org>;
 Tue, 29 Dec 2026 07:27:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798558076; cv=none;
        d=google.com; s=arc-20260327;
        b=KViYiOsU7TXwf9aV1gCyk5OTzpnaFZ1hNkpgoXtI5BkXeyGeU7nSXPaqu1P3hJurG0
         HS1j8PkXWMfPfmh0vmYK/gj48/XsrxFxadRwYWqEO+ru1E7ru2vqGcO5cd0OaWWa1NPg
         E3/RoQt5n2u5xU2z5suGkbawbGGsrQ10SNBllZlIcqQKW/QNdvTMyblpcgAlBw8oHWGS
         PSO0kReoI2ChbO+VIhVcAuRAm6k+gUCKa0TZ8TlagmSVAW5bfjhTCy+cC8SWiNC1VYTK
         pFJVEXKNfqh0zGgwZn5ew560G7lCP54cKzHJvXVDj3t9BUbEu00BN3CftZcSbCoxP4gD
         orDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=YsmfElVe1DG7xdECP/e2XksrQFN4epZpE0V96faQl+g=;
        fh=s1h8N4U4ASgl2diPi2yKjEmsLSTuwbZjYBDYrAXLUvw=;
        b=i5GthtKCiZzjP5CK0QvVWvYjSv1kc1iIVOpmHdE/36ofJ4M1FE9DqP8dGiVtTTGNX4
         THnnrtf98cLeY/Sau/WXjbf2yQRzhpRp4ESayoSU9hwhQ4baMV2rClarhvNPulCVib5i
         INvTlAl4BdKBEIV34kiLJ0coYAUxRhr30WfItu02Md07eIq9KajZ/DHBIL1cv45wKwlG
         eioneNfq2rBLDXY8fbDRTdtS70nQz9fAch4/88ibJo1iy9pKBXjelbIAEdyPi3dIxOeQ
         DFsDpB509H77fKQZvmtLvCkPfgKd2GHJylpCG4Ia2Hv0IuvTkneXbzsSdfjs1T3w3QwN
         YtHg==;
        darn=alsa-project.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798558076; x=1799162876;
 darn=alsa-project.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YsmfElVe1DG7xdECP/e2XksrQFN4epZpE0V96faQl+g=;
        b=ayVYz2VzOXHefgnWkCsTPBgdJn/p1JOtQEi+ZJWgKUeueiJ0lHoXO1AFE6SzVsYR0T
         mTni6oMr7+WVWRJlS2LjNBG8UFNfOC4lnXxwO/bs7mjBjHjd0QEVG/nsYzInF3bb6Z/G
         ycfvOOW0WzPC71f2C1ZC2MB1mLJdo747ALMA7RLd5rukOnVcKp3vkTxHEjp96sH4gMzb
         sFK1/icSDhrdGpjawhPBgk4Dolh0KWuZRxqvvpIYnd6WvQmLKD7xksteWATlMJG7TpCu
         pixEhPvPyRK0/GNBPzLobZscIRmxPCb+RwqMGbJtda7Sj6lGiRf3ZZdNBceCWmhWNliJ
         gXfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558076; x=1799162876;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YsmfElVe1DG7xdECP/e2XksrQFN4epZpE0V96faQl+g=;
        b=gU0lYOgNa8nU61gDKiv5Ci9skxtvDUVbgLnPrRb/FalCNTWovDKbosXsdI7H88v7si
         G1g4ypOeVyXPHroQSQebAp/U1Qmd39FYmnD2qWR3hqlPGQMtwRY7Kfx5WTyYTLwyfapJ
         sYHPm/W0F5dach4MaI6KJCBt7SzXu/hEbLKe3aWhX7r1JjHEJJRl49y7C4yc69LEuBcQ
         nuVgFp+8GSz35/ApIioL5fOyGg8YNbPAlNo7W+hhxiG+/L3WloK/imfMjaJ0qrzgic6S
         rZwDuBSQXtQysnWH9R7htxtBgTNVBM+APsd3TNeF+CBBxwN8jQY/cEFg7ZidJ4+lmBrd
         /lLg==
X-Gm-Message-State: AB4q+uFLagRJxwHaLRT7ny94RSR6sxXy/pBAnJupINSYtBwqCblA9Wco
	jkP47FpBJ8Q5EtHAg6s9JJ2927L1Yez2gqDv4GnfShxVivr2ByFU52vpuADkCbLnZRz8niSCg6m
	jzWqN0CvkDHlFoNCSdFPZ3aTIY09+lC/KpJNNF7FXbQ==
X-Gm-Gg: AZFdTZcTxNydLJ6haPhaRa/phmjIyDByiCe0vAfWbrgqkkpfV1NWfQgNKRuUgMLj5Hb
	jQ5iaenwEK5T3ZSQcz9QgbUPN/r2dp4hNAs01LF4VHfsbxP+2IN+0gkQcl9IlPaCpMzNt2zuaEB
	d6zqeNiFxkAi28VSHyyw3dyKhoyzcwuCJsrAGYJLsZO/ywFPBiUUdCNS90CP1hPIMQDN0q57ApJ
	WfuQvHUM46wbTRghxylvwY2Hp+bLDCNrZGy9+iVDifil5yZ3q9G9/6/rvm6MzFTTUaSU1uV5fq8
	vrUAZzu06mrKbl2P0hUKKpVZ4JfAXLuPTOuvWwj8FE2O04/gxXUrhUUcddn7KcZr/GEqWcJdzr7
	VEjtzJqj46lbysHZ9c23jUCao2rVrnj6Qaa8184B0/qhinEVyDicov1lCWP1hDyK5eUrHq85A+E
	A1SUWZiQ5UvJGgo0RL2e1rQqI1OLm2UPUdBABNZQ==
X-Received: by 2002:a05:620a:258b:b0:953:2649:e496 with SMTP id
 af79cd13be357-9562ce9a2b6mr4465041285a.64.1798558075545; Tue, 29 Dec 2026
 07:27:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Hvedya Cher <fchernouhov@gmail.com>
Date: Tue, 29 Dec 2026 14:27:43 -0100
X-Gm-Features: Aa3M54rPPYzLqW-n0PK8bAmNb8Tv5Hn9KAA4B_ol33GurHTb6RUuEX8Bq-uFFGY
Message-ID: 
 <CAK+FGRu7MifGTnsD93iepa2DVqxj1aBXRsv6UBb6yAGYm2h1_w@mail.gmail.com>
Subject: [BUG] ASUS X540NA (ALC256, SSID 1043:1de0): phantom pin 0x13 chosen
 as Internal Mic, real mic on 0x1b
To: alsa-devel@alsa-project.org
Content-Type: text/plain; charset="UTF-8"
X-MailFrom: fchernouhov@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: O4X4WVXNIF2W5WCDJP4HTKJXM37XKTFP
X-Message-ID-Hash: O4X4WVXNIF2W5WCDJP4HTKJXM37XKTFP
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:32:02 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/O4X4WVXNIF2W5WCDJP4HTKJXM37XKTFP/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Hello ALSA / HDA maintainers,

I would like to report a microphone routing issue on an ASUS X540NA laptop
with Realtek ALC256, and describe a verified workaround.

Hardware / software
-------------------
- Laptop: ASUS X540NA, BIOS X540NA.308 (02/27/2018)
- HDA controller: 00:0e.0 Intel Celeron N3350/Pentium N4200/Atom E3900
  Series Audio Cluster [8086:5a98] rev 0b, subsystem ASUS [1043:1de0]
- Codec: Realtek ALC256 (HDA:10ec0256,10431de0)
- Driver: snd_hda_intel / snd_hda_codec_alc269
- Distribution: Linux Mint 27 (Ubuntu-based), kernel 7.0.0-48-generic,
  PipeWire 1.6.2 + WirePlumber
- Current modprobe options:
    options snd-intel-dspcfg dsp_driver=1
    options snd-hda-intel model=alc256-asus-mic

Problem
-------
With model=alc256-asus-mic, the driver's pin configuration is:

    init_pin_configs:
      0x12 0x40000000
      0x13 0x411111f0   (unused/disabled in BIOS pin table)
      0x14 0x90170110   (speaker)
      0x18 0x411111f0
      0x19 0x411111f0
      0x1a 0x411111f0
      0x1b 0x90a70130   (internal analog mic)
      0x1d 0x40479a2d
      0x1e 0x411111f0
      0x21 0x03211020   (headphone)

    driver_pin_configs (from alc256-asus-mic):
      0x13 0x90a60160
      0x19 0x04a11120

The ASUS fixup overrides 0x13 as a digital/internal microphone and 0x19 as
Headset Mic, while leaving 0x1b at its BIOS default. The resulting inputs
reported by the driver are:

    Internal Mic=0x13
    Internal Mic=0x1b
    Headset Mic=0x19

The first "Internal Mic" option (0x13) is a phantom/DMIC pin on this board:
recording through it returns exact digital zeros at every gain setting
(0 dB and up to +30 dB boost). PipeWire/ACP selects "Internal Mic" (0x13) by
default, so the built-in microphone appears completely dead for users.

The real analog microphone is on 0x1b. With the 0x1b pin routed through
mixer 0x23 input 3 to ADC 0x08, real room audio is captured (speech, claps,
music from a TV in the room) with a dynamic envelope and spectral peaks far
above the noise floor. 0x13 only produces zeros even with its selector 0x24
and ADC 0x07.

Root cause
----------
The generic-looking ASUS ALC256 fixup alc256-asus-mic applies a pin override
to 0x13 that is wrong for this X540NA (SSID 1043:1de0), creating a phantom
Internal Mic and hiding the real mic 0x1b as a secondary source. This is
similar to the already-reported ASUS E402NA / X409DA / VivoBook 15 cases
where 0x13 is a phantom DMIC pin and 0x1b is the actual analog microphone,
but I could not find a report for X540NA 1043:1de0 specifically.

Working workaround
------------------
1) HDA firmware patch (/lib/firmware/alc256-x540na-mic):

    [codec]
    0x10ec0256 0x10431de0 0

    [pincfg]
    0x13 0x411111f0
    0x19 0x04a11120
    0x1b 0x90a70130

   and modprobe option:
    options snd-hda-intel model=alc256-asus-mic patch=alc256-x540na-mic

   This disables phantom 0x13 and exposes 0x1b as the single Internal Mic:
    dmesg:
      snd_hda_intel ...: Applying patch firmware 'alc256-x540na-mic'
      snd_hda_codec_alc269 ...: ALC256: picked fixup alc256-asus-mic
      Headset Mic=0x19
      Internal Mic=0x1b
   Tested via modprobe -r/insmod without reboot; survives module reload and
   alsactl restore.

2) PipeWire/ACP mixer workaround (user-level, no root):
   On this ALC256, ACP merges "Capture" and "Internal Mic Boost" and sets
   boost to +20 dB at startup, causing overload. Overriding the ACP path
   config in ~/.config/alsa-card-profile/paths/analog-input-internal-mic.conf
   by changing [Element Internal Mic Boost] from "volume = merge" to
   "volume = zero" keeps boost at 0 dB while the user slider controls
   Capture properly. (This part is a generic Realtek/ACP issue, but it is
   needed for usable levels on this laptop.)

Verification
------------
After the patch and restarting PipeWire/WirePlumber, the default PipeWire
source records the room correctly:
- TV off baseline (2 s, default source): bands 1-2 kHz and 2-4 kHz about
  -75 dBFS, noise floor in speech/music band.
- TV on, three independent 2 s recordings through the default PipeWire
  source: 1-2 kHz and 2-4 kHz bands 10-18 dB above the TV-off baseline,
  musical spectral peaks 420-2873 Hz, 100 ms block envelope varying by
  6-9 dB, peaks -33..-37 dBFS, no clipping.
- Direct ALSA loopback test: played 1 kHz and 2 kHz tones out of the
  speaker; recorded through 0x1b with clear peaks at 999.8 Hz and 2000.2 Hz.
- 45 s live room recording with TV and claps showed room transients
  (10 ms peaks ~13 dB above local background).

Requested upstream fix
----------------------
Please add a proper pin override/quirk for ASUS X540NA (PCI SSID 1043:1de0):
treat 0x1b as the internal analog microphone, 0x19 as headset mic, and do
not expose phantom 0x13 as Internal Mic. Ideally the quirk should apply only
to this subsystem ID, or the alc256-asus-mic fixup should be split/adjusted
so 0x1b is selected by default on boards where 0x13 is not wired.


Thanks
