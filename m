Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC0D606A330
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:11:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=ul4jMqF4
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 77B2F60B26;
	Mon, 21 Dec 2026 19:10:58 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 77B2F60B26
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797876668;
	bh=HGQdsDZsyHIXIUv101gE3R+3OvXUMqyrmgDQKY7fLwI=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=ul4jMqF4bkxBtP2RnFi9FkuQhiyRyq2Lrv/zzLNwLFdQ81Jn52JplJx1GFW0ADJXo
	 CamHYexnyfl7QwEUjBeS2iX5d4ciuNcRRED1hrUQxwF7WuooAfxdHtvQVIdHryKxeO
	 UaiwtbjQXgs2LJue+3TSCM7Zl/Ehkx33IiA6Sfw4=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 34711F89E43; Mon, 21 Dec 2026 18:53:25 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id DA002F89E47;
	Mon, 21 Dec 2026 18:53:24 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id CA69DF8053D; Mon, 21 Dec 2026 16:31:41 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797867100;
	b=ctcXtJaGade+f59qBpoeyRXMjY77uCM7Msnw3RUFbbhEOzGWcXGN3/7ledGafuu+aNxF
	 yn5LQJ+TeKDrIwzr0663+VLSP72R2qkBEzGdkw053dMFa7ShtJuouriBXwNw52ACeN9Mr
	 FToFWe5OEd4shndtyPWLc66qMUBxXf9HDSJg0GEMn4LYniXi263iQpo7jU94wpO0xxdD7
	 5oNYT9WYBySGAOTBYFIE/YFQh7oPFhvoeVf/xc8wJ03d7/dS5eOGrZaDsb6vZHIK9RQEk
	 ZzrIwG4+Xm8ha8HpoNdkI+/416djLhRHYeuIuiE0rUEzq85u4isVmj1mkb/m6dF1gGw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797867100;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=HGQdsDZsyHIXIUv101gE3R+3OvXUMqyrmgDQKY7fLwI=;
	b=D7KtZwdp9F+m2cEq5Im2FutGuaItguOb1zrgOcjrxzBk/Ac5Bqge9i4VjThs2diBaocj
	 zHnw+MAf9KAJZX6Ydlos2lJVnrpXLtm/FDXXPedEhg1fRDFZrrVnGODUvCQiFtU7QKDA9
	 yjwlUfHRgmMwcS38bqqMAZGmjq59vBqDGDPFDu5N2auk1E5bYjk+7XRa19MfwuWKCCFqs
	 fv2HJnq1y9ck5M/UATbFNtGv/YhH34BK3ezjtCDwLUqVK5juApbu5bxZxxfQcANDD+bWx
	 Y+Wr/eO4D9SqevHHGrrxnCGpF+KlvcYF5BqNKFWC+T6AgTp8O9gCMm+cldzMuXAfOVQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id C95E2F8049C
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 16:31:39 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz C95E2F8049C
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bdb10988eeso15693975e9.1
        for <alsa-devel@alsa-project.org>;
 Mon, 21 Dec 2026 07:31:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797867099; x=1798471899;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lBu+37zkweu8haJ1n4OCcoBDsvmrk15rz/gtwtz5cYQ=;
        b=cXJtnj3DNtUS2QfLHPgz69xXKJDTS3w9c/kVhgby6F9zDU8dxF5ZOqcIv+0y9y2P5D
         LSYBMTNzip5Q1tNIFgoE8aw4H5CUONPcI94PRZZvKtrj3r+gVLKXg3m4xR54fdQDD4WE
         xo6pXhCoUzsR4Es+gCXJOuc/8aetN4lALc+CugfuhcDt1z83TBQ8JTkleJ+urOndF7Pr
         iag0wVs3BYnzQgnO/VqVGxFHmszg0/U+EgSOQ2aQvA7Cn70Utk67fNor0CrxG9MxHkZ2
         T0jFv3zJk45FuFWmkfHcZnS7b1a19mWzON/oBznP3miMmnyQNNFu8xG+iNx0fkY048RT
         m17w==
X-Forwarded-Encrypted: i=1;
 AL+hErHECTtBOcKHU60D+H28gSbmfLZYEhHtHoQCHJ/JqHbyCRqP+ElWgF2YxYITFzhUDO6cxFfwlAKWn5hq@alsa-project.org
X-Gm-Message-State: AB4q+uFqz6YZ+PMMa51FpP8O71K7oM66tnEqGnBcbVcynG//I7b1NhzG
	8ioXlONoiGKWOz8SLBmFawwQAcb86pId3ZgCPYMpDUInji1AgA1krXkD
X-Gm-Gg: AZFdTZexmif8cz/KiBIx8IhVo2y/bG/DjGicC6+F/pVU3J6kjOU4/EDajhu03aAvsK+
	gvq/HJcEYoR+KlDdOuxiyc7m/Q8cqrW2uSz0sArTmgnKQaC0IjQuGLnL9wxRNxzbTTDSbAcNb7i
	bK1cOzk1qnoWtvZlrVhJ9yoJ+NCcdyWbVPKMeBejjQ2OqNfKQONloFjwChBSeCKbJtDBalGBT25
	aJQykI48IjVXFw038SkRJ2MzKWPBil2MhCRqsTGgOCFyoIVPi/eomm0kgmHLCFNIWJGqxumGBBl
	cpVLlquEV3KrPlo2Kn1xoFcjYme0P8TUUqfIEVjnBDEZ/chPZTSxo40o+WZ61/MCaypp00YA7rS
	C0v2pZKtV+WDoSgW2YvUg7N9GToExB+rV5xiSHDylPX9Wdh8TVyE1e7ylZse34u/G+2vSknA46S
	AHeqZD66AlClVDfi4inaEORsFfS5/HWHwFSTf5JLj5IHV8PkZ0bSD5AJaj/4spAc+p+KD4rbtD6
	xpTsiBYp6wqSPIN6Z2wXTwIWxKJqC8bmSdCrHTD+78g0LX20zUQDLosuQwXEmxiJdW6zr7YDrVE
	+jf1XeZ5VZB8Ll5uwAfbwR7VD41q7Yj1zyuj6ziUPFZRVjDYMQWQ+NCW/UCeS0HWmuJMNR03b1o
	rgPJxCVpa8NSd8L8s/atOtPU3H+K/KVGvVYJP3fnlSVJcBgEKu0n0XFernynGH/VcSeka0iCA+X
	03igF4iLg2CHDm+uj5imCkBA==
X-Received: by 2002:a05:600c:8411:b0:4bd:cc48:2506 with SMTP id
 5b1f17b1804b1-4bdcc482724mr18598735e9.15.1797867098554;
        Mon, 21 Dec 2026 07:31:38 -0800 (PST)
Received: from cachyos.tail5c16e2.ts.net
 (2a01cb0c82caf900a186612f304bfea5.ipv6.abo.wanadoo.fr.
 [2a01:cb0c:82ca:f900:a186:612f:304b:fea5])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5598671sm175912415e9.9.2026.12.21.07.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:31:37 -0800 (PST)
From: =?UTF-8?q?Isma=C3=AFl=20Bahloul?= <ismail@ismailbahloul.com>
To: linux-sound@vger.kernel.org
Cc: tiwai@suse.com,
	perex@perex.cz,
	linux-usb@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	ismail@ismailbahloul.com
Subject: [PATCH v10 0/8] ALSA: usb: RME Babyface Pro (proprietary mode) driver
Date: Mon, 21 Dec 2026 16:31:28 +0100
Message-ID: <20261221153136.355620-1-ismail@ismailbahloul.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-MailFrom: i.bahloul01@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: W3N2TV5G2XO3J4MFVE3LFZWXQKISZATB
X-Message-ID-Hash: W3N2TV5G2XO3J4MFVE3LFZWXQKISZATB
X-Mailman-Approved-At: Mon, 21 Dec 2026 17:53:04 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/W3N2TV5G2XO3J4MFVE3LFZWXQKISZATB/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

ALSA: usb: add a driver for the RME Babyface Pro / Pro FS in its
proprietary USB mode, as a standalone driver modelled on the
interrupt-streaming design of snd-usb-caiaq: PCM streaming on the
interrupt endpoints of interface 5, the cached-state mixer surface,
the front-panel poll and the hardware DSP EQ.

v10 is the v9 series re-cut patch by patch for the v9 review.  The
fixes reported there are folded into the patch that owns the code,
so each intermediate state is the v10 code for that patch, not a
v9 state with a fix-up patch on top:

* core (1): a URB refused with -EPERM by a racing kill is the stop,
  not a stream error; a failed probe returns interface 5 to alt 0;
  include guard; the 128/256-frame periods split into two URBs with
  one and a half periods in flight; the handlers copy at the
  hardware pointer without reading the application's position.
* masters and crosspoints (2): one bf_master_write() helper for
  the four master registers, and a failed write puts the cached
  level back; file-local helpers are static and their prototypes
  are gone; the cached controls' get callbacks take the mutex; the
  cross-register clear is dropped (the crosspoint write already
  sets those registers); the crosspoint controls are named with
  their destination ("PB1 to AN1/2 Playback Volume").
* preamp (3), routing flags (4): the get callbacks take the mutex;
  DIM step 0 stays muted; DIM goes through bf_master_write(), so
  the resume replay applies it from the first master write; there
  is no stereo-split control (it changed nothing in the hardware:
  TotalMix FX writes nothing for a split either).
* suspend/resume (5): the masters are replayed with DIM applied
  and without the cross-register clear after the crosspoints.
* front panel (6): byte2 with bit 7 is the OUT counter, also past
  0x9f, never an IN position; SET toggles 48V in IN mode only; a
  SELECT release, an IN-pair switch or an output switch in the
  same poll as a wheel click drops the click; the wheel and SET
  helpers lock before reading the selection and the MIX enter/exit
  writes go under the mutex; the OUT resync tests the dimmed level
  against the 8-bit floor; the fast-poll and alsactl-restore
  windows cannot reopen after a 32-bit jiffies wrap; the urb_split
  test knob is gone (it is in no patch of this series); the "Front
  Panel Button" control is enumerated (None/IN/SET/MIX/OUT/SELECT/
  DIM); "Front Panel Selection" writes in the re-probe restore
  window fail with -EAGAIN instead of being silently dropped.
* DSP EQ (7): no left shift of a negative value in bf_exp2(); the
  cascaded shared gain saturates; 0 Hz is an inactive band and a
  band past Nyquist at 32 kHz is held below it; a failed EQ upload
  after a rate change is retried at the next hw_params instead of
  failing a stream that has already been re-pointed;
  bf_eq_band_words() is static.
* documentation (8): the design doc with the review corrections
  (caiaq, the class-compliant mixer quirk, PipeWire versus usbfs,
  the URB sizing, the hardware-pointer copies, the OUT wheel) and
  the MAINTAINERS file pattern for it.  Disconnect sets ->shutdown
  under the mutex throughout (patches 1-4 and 7).

Previous version: https://lore.kernel.org/r/20261209172901.61994-1-ismail@ismailbahloul.com/

Testing:

* Hardware, Babyface Pro FS unit (firmware 322), module built
  from the final series state against the running kernel's
  headers: tools/kernel/regress.sh --dur 1 --mixer-restore
  --disconnect-test passes 41/41 (full-duplex sweep, 9 rates x
  4 periods, no xruns; runtime period renegotiation; start/stop
  stress; mixer cache restore across unbind/rebind; disconnect
  mid-stream and rebind). 21 Dec 2026.
* Each patch of the series checked out in turn and built
  in-tree on the base commit (x86_64 defconfig,
  CONFIG_SND_USB_BABYFACE_PRO=m, clang, W=1): clean, no
  warnings. The seven code states also compile clean with W=1
  as external modules. Sparse is clean on the final state, and
  the final state builds for i386.
* The series applies cleanly with git am on the base commit,
  and the resulting babyfacepro.c/.h/-ctl.c are byte-identical
  to the development-tree code they were cut from.
* scripts/checkpatch.pl --strict: clean except the known false
  positives noted in patch 7 ('ang', BIT()) and patch 2's
  MAINTAINERS warning, which is series context (the entry is in
  patch 1). The documentation was not rendered (no sphinx on
  the test machine).

Not exercised on hardware in this run: S3 suspend/resume and
the front-panel gestures (wheel, SET, SELECT), which keep their
v9 validation from the development tree.

The resulting code is the development tree's final state; the
v10 changes above are folded into the patches that own them, so
the hardware run covers the series as sent.

Ismaïl Bahloul (8):
  ALSA: usb: add RME Babyface Pro driver core (probe, PCM stream)
  ALSA: usb: babyfacepro: add output masters and crosspoint routing
  ALSA: usb: babyfacepro: add mic preamp, phantom/pad and input trim
  ALSA: usb: babyfacepro: add routing flags and varispeed pitch
  ALSA: usb: babyfacepro: add S3 suspend/resume
  ALSA: usb: babyfacepro: add the front-panel poll and controls
  ALSA: usb: babyfacepro: add the hardware DSP EQ
  Documentation: sound: add the Babyface Pro proprietary-mode design doc

 Documentation/sound/cards/babyface-pro.rst |  228 ++
 Documentation/sound/cards/index.rst        |    1 +
 MAINTAINERS                                |    7 +
 sound/usb/Kconfig                          |   17 +
 sound/usb/Makefile                         |    2 +-
 sound/usb/babyfacepro/Makefile             |    4 +
 sound/usb/babyfacepro/babyfacepro-ctl.c    | 4102 ++++++++++++++++++++
 sound/usb/babyfacepro/babyfacepro.c        | 2085 ++++++++++
 sound/usb/babyfacepro/babyfacepro.h        |  569 +++
 9 files changed, 7014 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/sound/cards/babyface-pro.rst
 create mode 100644 sound/usb/babyfacepro/Makefile
 create mode 100644 sound/usb/babyfacepro/babyfacepro-ctl.c
 create mode 100644 sound/usb/babyfacepro/babyfacepro.c
 create mode 100644 sound/usb/babyfacepro/babyfacepro.h

base-commit: 07538242a33fe14b159cf484896eaca7558173a7
-- 
2.56.1

