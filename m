Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C26E7606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  9 Dec 2026 21:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=uewNu7Gg
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 152F56021C;
	Wed,  9 Dec 2026 22:02:32 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 152F56021C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796850157;
	bh=Iuix6D1Ipy5bW6BXChNAVhtbCxvDb1Y3k9tl9BOP/t0=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=uewNu7Ggs+qDaS72bw2hUmq3aeM/Y+kzR8KsLJOtMR6qK0oUn4SVSxNQnGvcY0pr1
	 EAsK0enVwvJPzY3ye1toFS35g9hy6aOlmjEpduybjSCgx0a/CVjewy8jC6SK3jKxQr
	 gdl1rOF8Nq1ZHCiEy8CmZdiMGIrc+VDrU3sa7I1M=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id B28CAF80709; Wed,  9 Dec 2026 22:01:53 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 5465FF80707;
	Wed,  9 Dec 2026 22:01:53 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 002E5F80510; Wed,  9 Dec 2026 18:29:25 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796837358;
	b=qoeSJmY6QKArVYv2/OPhEQhspqk9crHlsGnlvLUuuikhbqxPD+6fPtpuxVGyf4jDt94g
	 PlDdRiEQUahngyzUD6gpi3GgPe7rYU/LXAmtfbZ1Qzg5j4A+DVu7jhJ9Q10VEXI5Fu9ze
	 PS9o+MmaLncihwcaoEzlkptPH8TzBdYU0rdj0LK0YcBYSdFRGBT+fQWpJE3vGEU4OCdVj
	 ZwMTpwM0bFZ8u/Ihn9UzkE9+dzHneOyJIlhIIYVFSKTj5WEa/uY1v5GSZuHlDbAjh+6x9
	 Y948efCuIND1yqKK709TYo6MVi8wDE5TAbb/CD0tez7jkfr85FjNbetyED0aLzOF/Lg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796837358;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Iuix6D1Ipy5bW6BXChNAVhtbCxvDb1Y3k9tl9BOP/t0=;
	b=m86PK6WHluQpfYgGBB6WarF9GeVdYUasegwuNP3fEhUlQeka9IEg1YsMoY7rRuWJ9YxB
	 G8uArpnwGw1BtH6s7ToO9wHdGBom5q6UR7fFoEG5dFm+RTR8Y2PkwxAjxsQIERZIDVD9x
	 Uelv4ZcXqwvx+idLVlRUAAvMOg7wBIsrXw01ajftpKU63+HczaJmElt3gD4z4d0XVSeRZ
	 IxxWiVKq+b5RVj24MqX3HKxslGfV0MyafiUS80EHKbu6tnGLOz1wVscjV5rlLw0NchOSl
	 0BHe3ft3R291ajLmbFe4o22kl4xb26OVudAKr9ysxo6AZDO9e3eWAglY/Y+PPN02pJw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id A4137F80518
	for <alsa-devel@alsa-project.org>; Wed,  9 Dec 2026 18:29:15 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz A4137F80518
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4deb7e5518aso861872f8f.2
        for <alsa-devel@alsa-project.org>;
 Wed, 09 Dec 2026 09:29:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837355; x=1797442155;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qJPW8taf2cKBMvWUdtufhdaEdygrZZmgTsZKelX2nxI=;
        b=QZC1F3z97LdWEEJJui3je2Jvku9e7gIx6SNPSN5+MZxIUjyFy/WG6MI93dkjhnG9Qb
         khVSxjpnazTTXCQD/MyZ0AbAY8ZwO3rWAzV27CvYcrEZKAVxUtmNoKD0EIJFpM7e6Lrm
         m4d8yfWd+iXU4Z9gPGlAvay7MElDDckWC+n8QiLYbPL53+MSw9YCqjttGq4tdjqkW4D7
         P9AWVYx8pSl0Mp1hPLBI90sOyeGx1G+52jELejswkeuTO3ObvhtWVDVV9Z/yu5tGm/BF
         +fJnq4hYlFKRMvISvBlDUwHH+JNgjCqcLwxDVxITZhqWXlfKYwoA0KaWnZuQ2cdAmf2X
         wd5Q==
X-Forwarded-Encrypted: i=1;
 AL+hErG+54NPUvgPFd8iujxVe7l9osisPdfyDhMHzqmPddHwT+kKFm0+LjgacLQ90aN07AsXNPEOHw5VFUYH@alsa-project.org
X-Gm-Message-State: AB4q+uExqQZhWNgTpHUs3UavzzFrcKvuPm91fQqSyIoQKP0z8isTMY2h
	ALKwMHf7GkrWn6fhPhbwjiexOViYhXjpXvebyJeRVbWHYThrMq9U7dz0
X-Gm-Gg: AZFdTZfO4nX/vuXtgsx/54jMGd5jnjKqhekIN8XhcVKi3crAIzzP8sSZD2FCqHQWPuy
	wNHt5JV55EA+snm+hVW1IhLmicsX725JNqZUeK1ChS+zDP+GyAmgtpRUKUfxIphg3lz5U/grfAS
	4kubFXokpxsr8FBMuIzl3utHJfDwaKs1xKWtHd7SMw/US3PH94PF/MFB78Oe4wh4eYl/IfNB6rs
	/IV2/nt2gr0DcC8uNvk4UN09TKlRBBKsfm4YydQyWW5IIpB8PugzI4FPmv6sNV6TK3Er1jhiXxZ
	6Rp6fyfU7nUXPox0iwLPXzFlpoHPwOV6FroZHWuX90BXAaiCxUbhvRWfIQKdKARDnE/p1GeS2eF
	sQ9ghfwSuzOthp3P4n5Kgip0z6x028pa1N0uHRYRmXcap7lOW+X4NG0T2fUIFFnWKeV+9cWIrKZ
	e4ASEcZusspmj8yvX5fgCjCrbYcYTjCu/cFwkP4D42OBm+/K3eFzdfQtCBKROih1uWkfPlcXZD6
	hikYlCg2fta3/Bq1afPugE5pDyVzyRl+HiBxYHKQsXzPTuN6RlYilJxiZBQLNG1yPCKCfCOz+Dz
	L4RRhNe7nr4NR26Btl+7JbSMlYNU75VCCvpHgSJXdbF5WSV72+XigICqitVXghfw048deIlMWYj
	e4BYDK39N1Wvx0c+HzpUHNJniKEhJUcpXGCokc3EAPjxJ016QVQIy6bQTVG9w5ymVTVitsazf8Q
	==
X-Received: by 2002:adf:e008:0:10b0:4a7:e4c7:2795 with SMTP id
 ffacd0b85a97d-4e04a07fa39mr4519606f8f.36.1796837354350;
        Wed, 09 Dec 2026 09:29:14 -0800 (PST)
Received: from cachyos (2a01cb0c82caf900a186612f304bfea5.ipv6.abo.wanadoo.fr.
 [2a01:cb0c:82ca:f900:a186:612f:304b:fea5])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e02a6188edsm7545440f8f.59.2026.12.09.09.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:29:13 -0800 (PST)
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
	=?UTF-8?q?Isma=C3=AFl=20Bahloul?= <ismail@ismailbahloul.com>
Subject: [PATCH v9 0/8] ALSA: usb: add RME Babyface Pro driver (proprietary
 mode)
Date: Wed,  9 Dec 2026 18:28:53 +0100
Message-ID: <20261209172901.61994-1-ismail@ismailbahloul.com>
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
Message-ID-Hash: 2OGQA3TY2HT5DRZP3IYX5DQSPFH45542
X-Message-ID-Hash: 2OGQA3TY2HT5DRZP3IYX5DQSPFH45542
X-Mailman-Approved-At: Wed, 09 Dec 2026 20:58:58 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/2OGQA3TY2HT5DRZP3IYX5DQSPFH45542/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Hi Takashi,

This is v9 of the RME Babyface Pro proprietary-mode driver.  The split
is unchanged from v5 (core, masters and crosspoints, preamp, routing
flags, suspend/resume, front panel, DSP EQ, design document).  The
series is now based on the sound tree's for-next (base-commit below);
the rebase only moved the context of the MAINTAINERS hunk.

Most of it comes from new USB captures of TotalMix FX, made with
usbmon on a unit passed through to a Windows VM, and from a user's
captures of the same software on a non-FS unit.  They showed that
several things v8 did were wrong in ways an application can see: the
crosspoint scale of the stereo sources, a single ref level for two
inputs, a DIM that could make a quiet output louder, and an EQ written
to the wrong inputs.  I would rather fix those before the driver is
merged than change a control's meaning afterwards, so v9 carries only
fixes.  The features added out of tree since v8 are left for a
follow-up series once this one is in (list at the end).

Two controls change shape, both in a direction a saved state survives:
"Instrument Ref Level" has two values (IN3, IN4) instead of one, and
the single "Width" control is replaced by one "<source> Width" control
per stereo source.  Everything else keeps its name and range, except
that the stereo sources' crosspoints now go up to +6 dB.

I also changed my address: the series is signed off with
ismail@ismailbahloul.com instead of i.bahloul01@gmail.com, and the
MAINTAINERS entry and MODULE_AUTHOR follow.

Changes since v8:

 - Probe and stream (patch 1), the Sashiko findings on v8.  Probe
   checks that the three streaming altsettings carry the interrupt
   endpoints the URBs are submitted to.  The URBs and their coherent
   buffers are freed at disconnect, once the session is down, instead
   of at the last close of the card, when the host controller that
   allocated them may be gone.  A failed session start stops both
   directions with an xrun, since the other one may have started and
   has no URBs left.  The period floor follows the rate through two hw
   rules, so a period the double and quad speeds cannot carry is no
   longer offered and then refused in hw_params().  Each unit takes
   the first index[]/id[] entry no other card holds.  The calls that
   disabled autosuspend at probe and enabled it at disconnect are gone:
   the driver does not set supports_autosuspend, so the USB core keeps
   the device awake anyway, and the enable at disconnect changed the
   power policy of the whole device, its MIDI interface included.

 - Crosspoints (patch 2).  A stereo source (AS1/2, ADAT, the
   playbacks) is 0x2000 at 0 dB and 0x4000 at +6 dB, as TotalMix FX
   writes it; only a mono input sits at 0x16a0 per side, the centre of
   the pan law.  v8 used the mono scale for every source, so the stereo
   sources read 3 dB off, stopped at +3 dB, and the playback default
   was 3 dB below TotalMix's.  The playback default is now 0x2000.  A
   saved level keeps its raw value, so it sounds the same and reads
   3 dB lower.
   The two high bits of wIndex in a 0x12 write are not a transaction
   counter, as v8 assumed: they are the two lowest bits of an 18-bit
   level, the way snd_bbfpro_vol_update() splits it for the same unit
   in class-compliant mode.  Cycling them moved the level of every
   output but AN1/2 by up to 2.7 dB from one write to the next.  Every
   write now leaves them at 0.

 - Preamp and inputs (patch 3).  IN3 and IN4 each have a ref level:
   +4dBu is bit 2 (IN3) and bit 3 (IN4) of the preamp byte, and Boost
   is bit 0 (IN3) and bit 1 (IN4) of the 0x21 commit, so the control
   has two values.  The preamp state reads back at wIndex 0; v8 read it
   at the write index, which always returns 0, and after the cold init,
   which clears it, so every probe found 48V and PAD off.  Probe now
   reads it first and writes it back after the cold init.  48V and PAD
   are written even when the cache already matches, because the cache
   can be stale.  Trim and phase have no registers of their own; v8
   wrote the trim level over the faders and a fader move dropped the
   phase invert.  Both now ride on every write of the input's
   crosspoints, the trim scaling the fader level in every output's
   mix.  The stereo split writes nothing, as TotalMix FX does: a joined
   pair and the same pair split hard left and right feed the same
   cells.  v8 wrote 0 dB on the left side and silence on the right.

 - Routing flags (patch 4).  DIM takes 20 dB off the current Phones
   level instead of setting it to -20 dB, which made any level below
   -20 dB louder; the v8 capture was made at 0 dB, where the two agree.
   The MS processor goes through the crosspoint write path, so a later
   fader move on AN2 no longer unmutes it.  The Width control wrote
   fixed values into the AN1 and AN2 crosspoints of two outputs, over
   the levels set there, although AN1 and AN2 are mono inputs.  Width
   belongs to a stereo source: "<source> Width" (-100..100, 100 is
   plain stereo) rewrites the source's four crosspoints in every output
   it feeds.  The replay helper, bf_state_apply_flags(), now arrives in
   this patch, where the first state it replays does.

 - Controls (patches 2 to 4, 6 and 7).  Every put returns -ENODEV once
   the device is gone, as hw_params() does.  The mute and loopback
   switches have one value and their get no longer writes a second
   one; the boolean controls use snd_ctl_boolean_mono_info().  Every
   snd_ctl_new1() result is checked.

 - Suspend/resume (patch 5).  Suspend moves the card to D3hot and
   suspends the PCM kept at probe, instead of walking card->devices;
   resume moves it back to D0, also when it fails, so a client gets an
   error instead of waiting.  The register replay is a helper called
   under scoped_guard().  Plus the autosuspend change above and the
   replay changes of patches 3 and 4, which drop the separate Trim and
   MS replays.

 - Front panel (patch 6).  The MIX wheel works on the stereo scale for
   a stereo source and writes through bf_xpoint_write(), so it keeps
   trim and phase, and does nothing while no channel is selected.  The
   poll work changes the IN/SELECT selection and the MIX seed under
   chip->mutex, as the Front Panel Selection put does, and each wheel
   or SET handler reads the selection once, so a concurrent put can no
   longer make one press toggle 48V on both inputs.  The panel state
   controls notify after the first poll, which runs after the card is
   registered.

 - EQ (patch 7).  Each strip's block goes to its own channel (byte 2,
   0-3 for AN1-AN4); v8 uploaded two blocks per strip, so AN1's EQ also
   acted on AN2, and AN3's and AN4's landed on AS1/2 and ADAT.  The
   high shelf's a1 had the wrong sign (+3 dB at 5 kHz came out about
   17 dB low), and the shared gain is the product of the three bands'
   b0/a0, not the last band's.  Both now match the words TotalMix FX
   writes, to a few LSB.  The low-cut slope factor divides with
   div_s64(), the put checks the whole long before narrowing it and
   restores the cached value when the upload fails, and a failed
   re-upload now fails hw_params() or the resume.

 - Documentation (patch 8).  No change.

Sashiko's review of v8:

You asked on v7 to fix Sashiko's findings or explain them.  Its v8
review raised again the v7 findings that were still open, so this goes
through all 36 findings on v8.  24 are fixed as described above.  The
others:

 - Module parameters in kernel-parameters.txt (patches 1 and 6): that
   file lists boot parameters; like the other ALSA drivers, these are
   described by MODULE_PARM_DESC.  I can add them to
   Documentation/sound/alsa-configuration.rst if you prefer.

 - "Mic 1 Capture Volume", "Phantom Power Mic 1" and "Pad Mic 1" with
   an index (patch 3): one name per kind of control, the index being
   the input (0-3, 0-1 for 48V and PAD).  I kept them.

 - The wheel counter stops at +-32767 (patch 6): it is a position that
   clients follow through its change notifications, and the end takes
   32767 clicks the same way.  The comment that said it is reset on
   read was wrong and is fixed.

 - A band at 0 Hz (patch 7): w0 = 0 gives alpha = 0 and a non-zero a0
   for every band type, so there is no division by zero and no shift
   overflow; the band is flat, or a shelf at DC.

The seven front-panel and probe points, five fixed in patches 6 and 7:

 - The selection restore window (patch 6) opens at probe, before the
   card is registered, and a resume no longer opens it again.

 - The MIX level when the unit is already in MIX at the first poll
   (patch 6) is seeded from the crosspoint, as a MIX press does.  The
   display value written when MIX is engaged now goes to the channels
   the wheel moves: none for SELECT None, both for Both.

 - The OUT wheel's own level (patch 6) is dropped when the master is
   set by anything else, the control or the balance wheel, so a stale
   offset below the floor cannot come back.  The resync at rest stays
   for the output turned last and is skipped while a side is below
   -64 dB, where the 8-bit codes are not known: it only corrects a
   click whose speed was guessed wrong, and the 16-bit level the wheel
   wrote is already right.

 - The SELECT hold (patch 6) is timed, 200 ms from the first poll that
   sees the flash, instead of counting 10 polls; the fast poll after an
   OUT wheel click made that 50 ms.  A SELECT press in OUT mode no
   longer steps the IN selection: checked on the unit, it keeps its
   selection there, and back in IN the next press only shows it, which
   the driver now follows too.

 - The EQ at probe (patch 7): the four strips are sent as off, the
   blocks EQ Enable Off sends, so a reload no longer leaves the
   previous filters running while the controls read Off.

And two explained:

 - The MIX wheel on Opt with no channel selected (patch 6): Opt is the
   AS1/2 pair, one stereo source, so SELECT has no left or right to
   choose there and the wheel moves the pair whatever the selection.

 - A selection put while the IN pair is not known (patch 6): the IN
   pair is not in the readback in OUT or MIX mode.  The put stores the
   value for its pair, and it is loaded when the pair is known (first
   IN readback).  Until then the wheels and SET do nothing rather than
   guess a channel.

Every patch builds on its own in the tree with clang, W=1 and no
warnings, sparse is clean, and the driver also builds for i386 with no
64-bit division helper.  checkpatch --strict reports no errors; the
known false positives are the same as v8 ('ang' for the CORDIC angle,
BIT() for the signed Q27 constant, and the MAINTAINERS note on the
patches that add files).

Validated on the unit (Babyface Pro FS, firmware 322) with this tree:

 - The SELECT and MIX handling of patch 6 with presses on the panel:
   the driver's selection followed the unit's LEDs through OUT and
   back, and TotalMix FX, captured with usbmon on the same unit, also
   writes the MIX display value to both channels of the pair.

 - regress.sh --mixer-restore --disconnect-test: 41/41 (every rate
   from 32 to 192 kHz in full duplex with no xrun, period/buffer
   renegotiation, start/stop stress, the mixer cache across an
   unbind/rebind, and an unbind mid-stream), with nothing in dmesg.

 - usbmon at probe: the four EQ strip blocks go out on ep 0x0A and
   complete with status 0.

Each fix was also measured on its own when it was made, on a Babyface
Pro FS (firmware 322): the stereo scale, DIM, the EQ words and the
split against TotalMix FX with usbmon; the low wIndex bits through the
AS1/2 loopback (a level that moved between -72.5 and -75.2 dBFS now
reads -75.24 every time); each input's ref level and EQ on the noise
floor of its own capture channel.

Known limitations:

 - USB autosuspend is not supported; S3 suspend/resume works.

 - The exact high-frequency warping of the EQ coefficients against the
   vendor curve is still open.  The other open points listed in v8 are
   settled: the preamp readback index (wIndex 0), the width ownership
   (it belongs to a stereo source), and DIM's scope (TotalMix's Main
   Out setting writes nothing to the unit).

 - The URB size and count are load-time parameters, though the size
   follows the period the application asks for.

Left for a follow-up series: the unit's MIDI ports in this mode, the
14-channel PCMs with the FX bus for host effects, per-source FX sends
and per-output FX returns, Cue and Main Out, Dim Level and Main Mono,
EQ for Record, and Meter Post FX.

Disclosure: as with previous versions, the reverse-engineering and
substantial portions of the kernel implementation were written with
heavy assistance from AI coding assistants.  All of it was verified by
hand on real hardware; the human authors remain responsible for the
result via Signed-off-by.

Thanks,
Ismaïl


Ismaïl Bahloul (8):
  ALSA: usb: add RME Babyface Pro driver core (probe, PCM stream)
  ALSA: usb: babyfacepro: add output masters and crosspoint routing
  ALSA: usb: babyfacepro: add mic preamp, phantom/pad and input trim
  ALSA: usb: babyfacepro: add routing flags and varispeed pitch
  ALSA: usb: babyfacepro: add S3 suspend/resume
  ALSA: usb: babyfacepro: add the front-panel poll and controls
  ALSA: usb: babyfacepro: add the hardware DSP EQ
  Documentation: sound: add the Babyface Pro proprietary-mode design doc

 Documentation/sound/cards/babyface-pro.rst |  218 ++
 Documentation/sound/cards/index.rst        |    1 +
 MAINTAINERS                                |    6 +
 sound/usb/Kconfig                          |   17 +
 sound/usb/Makefile                         |    2 +-
 sound/usb/babyfacepro/Makefile             |    4 +
 sound/usb/babyfacepro/babyfacepro-ctl.c    | 4056 ++++++++++++++++++++
 sound/usb/babyfacepro/babyfacepro.c        | 2053 ++++++++++
 sound/usb/babyfacepro/babyfacepro.h        |  579 +++
 9 files changed, 6935 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/sound/cards/babyface-pro.rst
 create mode 100644 sound/usb/babyfacepro/Makefile
 create mode 100644 sound/usb/babyfacepro/babyfacepro-ctl.c
 create mode 100644 sound/usb/babyfacepro/babyfacepro.c
 create mode 100644 sound/usb/babyfacepro/babyfacepro.h


base-commit: 07538242a33fe14b159cf484896eaca7558173a7
-- 
2.56.1

