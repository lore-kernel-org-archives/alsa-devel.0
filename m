Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6261606A6A6
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=BAeFt1sS
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id BC83C60B26;
	Mon, 21 Dec 2026 19:11:32 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz BC83C60B26
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797876702;
	bh=thevLL4cyZx5GlKIZI8aEj/8Y1N/3HvM5wLqX6Mv88w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=BAeFt1sS6l5zY4KhgbBZU1yrKhutcahxIH2QyMPTYfIVeHfQMS5xPYAi2EvcZgZ4+
	 U96sTo8/MT0aIMHWFMbFDgTjR5bCFJAvelgGXHGzi5dG0UrRJstyswsChFuvdfwxN2
	 GmAYY4YJMSi4BuXhDLEti6RmnGrSlbzddPfNMtJ0=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8D880F8976F; Mon, 21 Dec 2026 18:53:34 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 40FC1F89993;
	Mon, 21 Dec 2026 18:53:34 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 6702FF80602; Mon, 21 Dec 2026 16:31:48 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797867104;
	b=Tjq1aZTUCwx/DTHbyju0oY0Or0LfFugoCSK2jYdBHtiNXk0zNWEblu1NHL+xQ8eVMAyP
	 QxiRBIMq2rQUdAg6ecaJQFxqdWQDrdxI1pzPIfKsIxzJXlUQbiAGYf7a00NG9iF5m2y2r
	 k3XA1EkYsE0S0PQJKzev/FRVI5IN7IlCSuMKmfcO+9ZGpsjGHK/aJOVkKAoUZL8Xle0fV
	 13aL0aFc3pCQC7U8D9iszvhhoQlok5Sx/S47g53TZfnQxMFloui1m6g3Tj36e27rI9/TB
	 xn9ZwOtwB0d+tI7KvYFOi1GFjA0bHGhZA54cTBJtZmeARcl3EgB7A6z17SljQ0HUkJw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797867104;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=thevLL4cyZx5GlKIZI8aEj/8Y1N/3HvM5wLqX6Mv88w=;
	b=ENgGd7ksb6bcujsCcCRLKvHKm5kiYYS/ASlk7JJ7qH5S+wD6TwKQhnhMSb6TN5O8scwM
	 31dyx2zF0vEwybT+W7WAMXw8htvIXjg0AStzKK3Ey7I/hs9RFZGpaHHcpIBvPV2YsxezL
	 HZKU0V2/pgkt6hOvWWJ89BEwpBQl8QHfB/C79IzGt6gvCQ9p59Vr/mXt8amU+tEO92xRR
	 stXoUFMPI/gleo2f727Ze2myeKxO1WIhnoPozfQJVEExhDaesZ6ni54PxQBFMEonT68NP
	 KEXFLC74h3SOb22iTc8JtDD3hStIvrXDzvNTZhy7yaB7V1uE6zrnQZn6a+JCxmd2v3A==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id F29B3F804E5
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 16:31:42 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz F29B3F804E5
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso2936325e9.0
        for <alsa-devel@alsa-project.org>;
 Mon, 21 Dec 2026 07:31:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797867102; x=1798471902;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S0TlDsIcA7yOKo/UP2/nPykNeVwU8iSpaVsWLM1S/Os=;
        b=14C7sIFYxFwWaY46eQSGRzW/SUJzPUKUSasJaLPt3d9hmsioGXe+akUrMIinkdZiqp
         wQayth2DaCgBOqGvJZuRJFUa+9FrmoaN6YfHRVR0E2pThq8vgf/EI2NfCAXrA2X1Ql9M
         ZnMRVNHp2nvD6zT3ppQJellqsmT0Ei/K/Df6ZKg/Z7+UEBQr1hDZHmoQcj97/RAF9n1Y
         tvzoJPwHeEKCuQfzLowxrmGPpACvSsxeC6TmQU8H3uABt2LEMzSK5OzM+3BJPzTsNOcr
         tBSg/EVrwHSBPoY2tUhw0rt8baz3aNtxGGjfxmvpnUcOlyBQTm9iQoWQ74b9k3cqVH8i
         4zWg==
X-Forwarded-Encrypted: i=1;
 AL+hErG5Bffchd15JjRcxgRl0PmgjAWFa7i3iXz5kD9JfRPYlr/YhHcaZ0L+/XJ4b1pVPTJ2FEFdPyda6G7S@alsa-project.org
X-Gm-Message-State: AB4q+uEOl1WK3Ovv02oHrmT7V0xb6RDbgrRaOXkEVEW/G5/uM0y7ZaE6
	mJ065sgPvxwk5aUSsTNAsxMzDkqfU8Ey3WtEiJGuWHdmX3RhuwM97WI5
X-Gm-Gg: AZFdTZcVSDQCKt4MVijjXI4id+MsytaPboIQOqVywi0G7nhazgje3dwKgk7IDn8zNZg
	nFic4eEIcBNIS0rzOt8Uoy4QG4Q4Xskewmvi2IpnQdfYXX1Y/WE7E6Dy1Os+pAeIAgG1/EdN+M5
	MIGsW45b00BZ8i76tgWWwr3kOHQjEXvYSkVpiCsKPFrK5PrZ48Y2icwDZQ5yuz4jNFTHiFRthrS
	b3v3Qh8N7R30UzH3f4ytNTmlw7u7ChRkqxSkqpGkzQrt0YKv5gU96eMnLth9jhpK2NijVOoXz3A
	E4ieQFodo/USLJ8TFV/52N++8tDt8ekQe+HDqjZ+UQUc9JMQ+Jey+jUpHysR8e7CjiKknEwNMvJ
	4BvqgIN5v1HSiL5gdnJxoswOM0ftIcfcjfIFOjZaVXc8Os//zyL+Gl9VBYWzpbZ9+selGQNT2LA
	ZCDWgQadGmIuh17OR6x++euZ9dz9+Ym2Za99NWcF/gt5iQMFWfX4muWYA8Ug4TAVTykIoKpjLyX
	2t0p+daaV7UvkkjalP8HBm9CfwRdR+SiC1Q2FmxK4oH998rGvLRgHFuEUKFl1zygI+yE4E4Ghec
	zb8AIM+L5RJJEXWWEplOzKQEVKaSZt+Oaw37ZXbWzZJH2u8tpy3Rihp54MtHPqgfB08RpDIiX2D
	tyaX8UZmjXddDJ2Ppmq5u+SsQ80voaEwgbS6eJVgaAgaffSSZ892nnKsNbMMHTx7tn8ZiXAwZ/t
	iTOqMrkEJ9hzs5NV7sefBdaQ==
X-Received: by 2002:a05:600d:650f:10b0:4bd:a2c5:1baa with SMTP id
 5b1f17b1804b1-4bdcce39365mr5220475e9.14.1797867101832;
        Mon, 21 Dec 2026 07:31:41 -0800 (PST)
Received: from cachyos.tail5c16e2.ts.net
 (2a01cb0c82caf900a186612f304bfea5.ipv6.abo.wanadoo.fr.
 [2a01:cb0c:82ca:f900:a186:612f:304b:fea5])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5598671sm175912415e9.9.2026.12.21.07.31.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:31:41 -0800 (PST)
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
	ismail@ismailbahloul.com,
	David Fredman <davfre@gmail.com>
Subject: [PATCH v10 3/8] ALSA: usb: babyfacepro: add mic preamp,
 phantom/pad and input trim
Date: Mon, 21 Dec 2026 16:31:31 +0100
Message-ID: <20261221153136.355620-4-ismail@ismailbahloul.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221153136.355620-1-ismail@ismailbahloul.com>
References: <20261221153136.355620-1-ismail@ismailbahloul.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-MailFrom: i.bahloul01@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: WG32W6Z353JTSHQ7XE3LFVFHB74AY265
X-Message-ID-Hash: WG32W6Z353JTSHQ7XE3LFVFHB74AY265
X-Mailman-Approved-At: Mon, 21 Dec 2026 17:53:05 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/WG32W6Z353JTSHQ7XE3LFVFHB74AY265/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Add the input side of the mixer: phantom power and pad, the instrument
ref level, the four preamp gains, and phase invert and trim.  The mic
gain byte is packed: bits 0-4 count 3 dB steps and bits 5-7 hold the
0-2 dB remainder.

IN3 and IN4 each have their own ref level, so the control has two
values: +4dBu is bit 2 (IN3) and bit 3 (IN4) of the preamp byte, and
Boost is bit 0 (IN3) and bit 1 (IN4) of the 0x21 commit.  The preamp
state (48V, PAD, ref levels) reads back at wIndex 0, not at the write
index; probe reads it before the cold init, which clears it, and
writes it back after, so the unit keeps what it held.  48V and PAD
are written even when the cached state already matches, since the
cache can be stale.

Phase and trim have no registers of their own: they ride on every
write of the input's crosspoints, so a fader move keeps them.  Phase
inverts the L register; trim scales the fader level (fader x trim, the
trim on the master curve), in every output's mix.  There is no
stereo-split control: a joined pair and the same pair split hard left
and right feed the same cells (TotalMix FX writes nothing for a split
either), and the crosspoints are per side already.  A failed write
leaves the cached state as it was.

Co-developed-by: David Fredman <davfre@gmail.com>
Signed-off-by: David Fredman <davfre@gmail.com>
Signed-off-by: Ismaïl Bahloul <ismail@ismailbahloul.com>
---
 sound/usb/babyfacepro/babyfacepro-ctl.c | 589 +++++++++++++++++++++++-
 sound/usb/babyfacepro/babyfacepro.c     |  63 ++-
 sound/usb/babyfacepro/babyfacepro.h     |  75 +++
 3 files changed, 723 insertions(+), 4 deletions(-)

diff --git a/sound/usb/babyfacepro/babyfacepro-ctl.c b/sound/usb/babyfacepro/babyfacepro-ctl.c
index f749d7bf6..4809c31ce 100644
--- a/sound/usb/babyfacepro/babyfacepro-ctl.c
+++ b/sound/usb/babyfacepro/babyfacepro-ctl.c
@@ -382,6 +382,40 @@ static u16 bf_xpoint_top(int src)
 	return src < BF_SRC_STEREO ? BF_FADER_TOP : BF_FADER_STEREO_TOP;
 }
 
+/* What a mono input's (AN1-4) crosspoint carries on the wire for the
+ * level the mixer set, on side `left` (the L register) or not:
+ *  - the pair's Trim scales the level in every output's mix (the DSP
+ *    applies it globally, PROTOCOL.md "Trim"), as TotalMix's
+ *    fader x trim;
+ *  - a phase invert NOTs the L register in every output's mix, a zero
+ *    cell staying zero (cap_ms2 writes 0x0000, not 0xffff).
+ * The cache (chip->xpoint) keeps the mixer's own level either way.
+ * Every write of a mono input's cell goes through here (the crosspoint
+ * write, the panel wheel), so faders, Trim, phase and the state
+ * restore all agree, and nothing is written behind the cache.
+ *
+ * The cells are linear (0x16a0 = 0 dB), so the trim is the master
+ * curve's gain over its 0 dB.  A fader near its top with a positive
+ * trim is clamped to the fader's top, so that pair's balance can shift
+ * there.
+ */
+static u16 bf_mono_cell(struct snd_usb_babyface *chip, int out, int src,
+			u16 level, bool left)
+{
+	u32 v = level;
+
+	if (src >= BF_SRC_STEREO)
+		return level;
+	if (chip->trim[src]) {
+		v = (v * bf_master_16bit(chip->trim[src] * 2) +
+		     BF_MASTER_0DB / 2) / BF_MASTER_0DB;
+		v = min_t(u32, v, BF_FADER_TOP);
+	}
+	if (left && chip->phase[src] && v)
+		v = (u16)~v;
+	return (u16)v;
+}
+
 /* Write a crosspoint slot on the wire: the pair's block of the map, see
  * BF_REG_XPOINT_BASE_L.
  *
@@ -406,10 +440,14 @@ int bf_xpoint_write(struct snd_usb_babyface *chip, int out, int src,
 	u16 base_r = BF_REG_XPOINT_BASE_R + BF_REG_XPOINT_STRIDE * out;
 	int ret;
 
-	ret = bf_vendor_write(chip, BF_REQ_CROSSPOINT, l, base_l + s->idx_l);
+	ret = bf_vendor_write(chip, BF_REQ_CROSSPOINT,
+			      bf_mono_cell(chip, out, src, l, true),
+			      base_l + s->idx_l);
 	if (ret < 0)
 		return ret;
-	return bf_vendor_write(chip, BF_REQ_CROSSPOINT, r, base_r + s->idx_r);
+	return bf_vendor_write(chip, BF_REQ_CROSSPOINT,
+			       bf_mono_cell(chip, out, src, r, false),
+			       base_r + s->idx_r);
 }
 
 static int bf_xpoint_info(struct snd_kcontrol *kctl,
@@ -568,3 +606,550 @@ int babyface_create_masters(struct snd_usb_babyface *chip)
 
 	return 0;
 }
+
+int bf_preamp_state_write(struct snd_usb_babyface *chip)
+{
+	int ret;
+
+	ret = bf_vendor_write(chip, BF_REQ_PREAMP, chip->preamp, BF_REG_PREAMP);
+	if (ret < 0)
+		return ret;
+	/* Boost's 0x21 commit value (0x0003) is NOT a persisted register
+	 * bit - PROTOCOL.md's "Ref level" section found it only in the
+	 * one-shot 0x21 value alongside the 0x17 state write, so it has
+	 * to be re-sent alongside EVERY preamp write (phantom/PAD toggles
+	 * included), or Boost would silently degrade to plain -10dBV the
+	 * next time anything else touches this shared byte.
+	 */
+	u16 boost = 0;
+	int i;
+
+	for (i = 0; i < 2; i++)
+		if (chip->ref_level[i] == BF_REF_LEVEL_BOOST)
+			boost |= BIT(i);
+	return bf_vendor_write(chip, BF_REQ_PREAMP_COMMIT, boost, 0x0000);
+}
+
+/* Phase (polarity) invert (AN1-4 only, PROTOCOL.md "Phase toggle",
+ * hardware-verified 2026-08-23): NEGATE (bitwise NOT, not two's
+ * complement) the L crosspoint register on every output pair's block.
+ * `chip->xpoint[out][mic][0]` keeps the PLAIN value the user set - only
+ * the value WRITTEN to hardware is negated (bf_mono_cell) - so the
+ * crosspoint control's readback still reports the real fader position.
+ *
+ * The negation lives in the crosspoint write path, so a later fader or
+ * panel-wheel write on the same slot keeps it (it used to write the
+ * plain value and silently un-invert phase until the next toggle).
+ * This sets the flag and rewrites the input's cells from the cache.
+ */
+/* The input's cells in every output's mix, from the cache. */
+static int bf_phase_write(struct snd_usb_babyface *chip, int mic)
+{
+	int out, ret;
+
+	for (out = 0; out < 6; out++) {
+		ret = bf_xpoint_write(chip, out, mic, chip->xpoint[out][mic][0],
+				      chip->xpoint[out][mic][1]);
+		if (ret < 0)
+			return ret;
+	}
+	return 0;
+}
+
+int bf_phase_apply(struct snd_usb_babyface *chip, int mic, bool invert)
+{
+	bool was = chip->phase[mic];
+	int ret;
+
+	chip->phase[mic] = invert;
+	ret = bf_phase_write(chip, mic);
+	if (ret < 0) {
+		/* Back to the old polarity, on the wire too as far as it
+		 * goes: a write may have landed before the one that failed.
+		 */
+		chip->phase[mic] = was;
+		bf_phase_write(chip, mic);
+	}
+	return ret;
+}
+
+static int bf_phase_get(struct snd_kcontrol *kctl,
+			struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
+	int mic = kctl->private_value;
+
+	guard(mutex)(&chip->mutex);
+	ucontrol->value.integer.value[0] = chip->phase[mic];
+	return 0;
+}
+
+static int bf_phase_put(struct snd_kcontrol *kctl,
+			struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
+	int mic = kctl->private_value;
+	bool invert = ucontrol->value.integer.value[0];
+	int ret = 0;
+
+	guard(mutex)(&chip->mutex);
+	if (chip->shutdown)
+		return -ENODEV;
+	if (invert == chip->phase[mic])
+		return 0;
+	ret = bf_phase_apply(chip, mic, invert);
+	if (ret < 0)
+		return ret;
+	return 1;
+}
+
+/* Input Trim (T button, AN1-4): PROTOCOL.md "Trim (T)" (cap_trim*.pcap,
+ * hardware-verified) - the analog input's own gain-trim, applied through
+ * the crosspoint registers (there is no separate trim register).  The
+ * captures pin TotalMix's value for a cell as fader x trim
+ * (`standard_raw`), and note that the DSP applies the trim globally while
+ * TotalMix re-emits only the selected submix.  So the driver scales the
+ * pair's cached levels in every output's mix (`bf_mono_cell`) and
+ * rewrites both channels' cells from the cache; `mic` may be either
+ * channel of the pair, and the base is derived (`mic & ~1`).  The FX
+ * send is left as it is.
+ *
+ * It used to write the trim alone, on the MASTER curve (0x2000 = 0 dB),
+ * into the pair's four AN1/2-block cells: that replaced the faders
+ * instead of scaling them, behind the crosspoint cache.  A trim of -6
+ * wrote 0x1000, putting both inputs into AN1/2 at -3 dB on the mono
+ * curve with their faders down, and a trim of 0 wrote 0x2000 (+3 dB).
+ *
+ * Trim is one value per pair, as TotalMix's linked strips write it, but
+ * is exposed as 2 per-channel ALSA controls, one per input strip.
+ * `bf_trim_put` keeps the pair's two entries equal and notifies the
+ * sibling control, so the cache never claims a split the strips don't
+ * have.
+ */
+int bf_trim_apply(struct snd_usb_babyface *chip, int mic)
+{
+	int base = mic & ~1;
+	int out, src, ret;
+
+	for (out = 0; out < 6; out++) {
+		for (src = base; src <= base + 1; src++) {
+			ret = bf_xpoint_write(chip, out, src,
+					      chip->xpoint[out][src][0],
+					      chip->xpoint[out][src][1]);
+			if (ret < 0)
+				return ret;
+		}
+	}
+	return 0;
+}
+
+/* Trim's control value is dB as well, -65..+6. */
+static const DECLARE_TLV_DB_SCALE(bf_trim_tlv, -6500, 100, 0);
+
+static int bf_trim_info(struct snd_kcontrol *kctl, struct snd_ctl_elem_info *uinfo)
+{
+	uinfo->type = SNDRV_CTL_ELEM_TYPE_INTEGER;
+	uinfo->count = 1;
+	uinfo->value.integer.min = -65;
+	uinfo->value.integer.max = 6;
+	uinfo->value.integer.step = 1;
+	return 0;
+}
+
+static int bf_trim_get(struct snd_kcontrol *kctl, struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
+	int mic = kctl->private_value;
+
+	guard(mutex)(&chip->mutex);
+	ucontrol->value.integer.value[0] = chip->trim[mic];
+	return 0;
+}
+
+static int bf_trim_put(struct snd_kcontrol *kctl, struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
+	int mic = kctl->private_value;
+	int sib = mic ^ 1;
+	long db = ucontrol->value.integer.value[0];
+	int ret = 0;
+
+	if (db < -65 || db > 6)
+		return -EINVAL;
+
+	scoped_guard(mutex, &chip->mutex) {
+		int old = chip->trim[mic];
+
+		if (chip->shutdown)
+			return -ENODEV;
+		if (db == old)
+			return 0;
+		/* One value per pair, so both channels of the pair change:
+		 * mirror the cache and tell user space about the sibling
+		 * control.  Set first, since the write reads it.
+		 */
+		chip->trim[mic] = db;
+		chip->trim[sib] = db;
+		ret = bf_trim_apply(chip, mic);
+		if (ret < 0) {
+			/* Back to the old trim, on the wire too as far as
+			 * it goes: a write may have landed before the one
+			 * that failed.
+			 */
+			chip->trim[mic] = old;
+			chip->trim[sib] = old;
+			bf_trim_apply(chip, mic);
+			return ret;
+		}
+		ret = 1;
+	}
+	if (ret == 1 && chip->trim_kctl[sib])
+		snd_ctl_notify(chip->card, SNDRV_CTL_EVENT_MASK_VALUE,
+			       &chip->trim_kctl[sib]->id);
+	return ret;
+}
+
+/* Phase and input trim - registered together since both
+ * are per-input-strip controls layered on the same AN1/2 monitor
+ * bus crosspoint registers the matrix in babyface_create_xpoints()
+ * already created controls for.
+ */
+int babyface_create_trim(struct snd_usb_babyface *chip)
+{
+	struct snd_kcontrol *kctl;
+	int src, err;
+
+	for (src = 0; src < 4; src++) {
+		kctl = snd_ctl_new1(&(struct snd_kcontrol_new){
+			.iface = SNDRV_CTL_ELEM_IFACE_MIXER,
+			.name = "Phase Switch",
+			.index = src,
+			.info = snd_ctl_boolean_mono_info,
+			.get = bf_phase_get,
+			.put = bf_phase_put,
+			.private_value = src,
+		}, chip);
+		if (!kctl)
+			return -ENOMEM;
+		strscpy(kctl->id.name, bf_sources[src].name, sizeof(kctl->id.name));
+		strlcat(kctl->id.name, " Phase Switch", sizeof(kctl->id.name));
+		err = snd_ctl_add(chip->card, kctl);
+		if (err < 0)
+			return err;
+	}
+
+	for (src = 0; src < 4; src++) {
+		kctl = snd_ctl_new1(&(struct snd_kcontrol_new){
+			.iface = SNDRV_CTL_ELEM_IFACE_MIXER,
+			.name = "Trim Volume",
+			.index = src,
+			.access = SNDRV_CTL_ELEM_ACCESS_READWRITE |
+				  SNDRV_CTL_ELEM_ACCESS_TLV_READ,
+			.info = bf_trim_info,
+			.get = bf_trim_get,
+			.put = bf_trim_put,
+			.tlv.p = bf_trim_tlv,
+			.private_value = src,
+		}, chip);
+		if (!kctl)
+			return -ENOMEM;
+		strscpy(kctl->id.name, bf_sources[src].name, sizeof(kctl->id.name));
+		strlcat(kctl->id.name, " Trim Volume", sizeof(kctl->id.name));
+		err = snd_ctl_add(chip->card, kctl);
+		if (err < 0)
+			return err;
+		chip->trim_kctl[src] = kctl;
+	}
+	return 0;
+}
+
+static int bf_phantom_get(struct snd_kcontrol *kctl,
+			  struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
+
+	guard(mutex)(&chip->mutex);
+	ucontrol->value.integer.value[0] =
+		!!(chip->preamp & kctl->private_value);
+	return 0;
+}
+
+static int bf_phantom_put(struct snd_kcontrol *kctl,
+			  struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
+	u16 bit = kctl->private_value;
+	bool on = ucontrol->value.integer.value[0];
+	bool cur;
+	u16 old;
+	int ret = 0;
+
+	guard(mutex)(&chip->mutex);
+	if (chip->shutdown)
+		return -ENODEV;
+	cur = !!(chip->preamp & bit);
+	old = chip->preamp;
+	/* Send the state even when the cache already agrees: the cache can
+	 * be stale (the unit's 48V can go off without the driver knowing,
+	 * seen after switching a stereo-linked pair one mic at a time), and
+	 * skipping the write then swallowed the request until the unit was
+	 * reset. The preamp state write is idempotent.
+	 */
+	chip->preamp = on ? (chip->preamp | bit) : (chip->preamp & ~bit);
+	ret = bf_preamp_state_write(chip);
+	if (ret < 0) {
+		/* Do not leave the cache claiming a state the device
+		 * never took.
+		 */
+		chip->preamp = old;
+		return ret;
+	}
+	return on != cur;
+}
+
+/* Ref Level (Instr 3/4) - see the constants' own comment in the
+ * header.  One 3-state value per input: item[0] is IN3, item[1] IN4.
+ */
+static const char *const bf_reflevel_texts[] = {
+	"+4dBu", "-10dBV", "Boost", NULL
+};
+
+static int bf_reflevel_info(struct snd_kcontrol *kctl,
+			    struct snd_ctl_elem_info *uinfo)
+{
+	return snd_ctl_enum_info(uinfo, 2, 3, bf_reflevel_texts);
+}
+
+static int bf_reflevel_get(struct snd_kcontrol *kctl,
+			   struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
+
+	guard(mutex)(&chip->mutex);
+	ucontrol->value.enumerated.item[0] = chip->ref_level[0];
+	ucontrol->value.enumerated.item[1] = chip->ref_level[1];
+	return 0;
+}
+
+static int bf_reflevel_put(struct snd_kcontrol *kctl,
+			   struct snd_ctl_elem_value *ucontrol)
+{
+	static const u16 ref_bit[2] = { BF_PREAMP_REF_IN3, BF_PREAMP_REF_IN4 };
+	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
+	unsigned int item[2] = {
+		ucontrol->value.enumerated.item[0],
+		ucontrol->value.enumerated.item[1],
+	};
+	int old_ref_level[2];
+	u16 old_preamp;
+	int i, ret;
+
+	if (item[0] > BF_REF_LEVEL_BOOST || item[1] > BF_REF_LEVEL_BOOST)
+		return -EINVAL;
+
+	guard(mutex)(&chip->mutex);
+	if (chip->shutdown)
+		return -ENODEV;
+	if ((int)item[0] == chip->ref_level[0] &&
+	    (int)item[1] == chip->ref_level[1])
+		return 0;
+	old_preamp = chip->preamp;
+	memcpy(old_ref_level, chip->ref_level, sizeof(old_ref_level));
+	for (i = 0; i < 2; i++) {
+		chip->preamp &= ~ref_bit[i];
+		if (item[i] == BF_REF_LEVEL_4DBU)
+			chip->preamp |= ref_bit[i];
+		chip->ref_level[i] = item[i];
+	}
+	ret = bf_preamp_state_write(chip);
+	if (ret < 0) {
+		chip->preamp = old_preamp;
+		memcpy(chip->ref_level, old_ref_level, sizeof(old_ref_level));
+		return ret;
+	}
+	return 1;
+}
+
+/* Gain scales.
+ *
+ * The mic preamps (AN1/2) span 0-65 dB in 1 dB steps, carried in a
+ * packed byte rather than a plain count:
+ *
+ *	coarse = min(db / 3, 20)	bits 0-4, 3 dB per step
+ *	fine   = db - 3 * coarse	bits 5-7, the 0-2 dB remainder
+ *	value  = (fine << 5) | coarse
+ *
+ * Above 60 dB coarse saturates at 20 and fine continues 3, 4, 5, so
+ * 65 dB is 0xb4.  Decoded from USBPcap captures of TotalMix on
+ * Windows (bbf-gain2/3/4.pcap, 48 writes, all matching).
+ *
+ * Bits 5-7 were previously read as a transaction counter and written
+ * with a rotating 0x20/0x00/0x40, which both discarded the fine part
+ * of the setting and applied 0-2 dB of error depending on where the
+ * rotation happened to be.
+ *
+ * The Hi-Z instrument inputs (AN3/4) are not packed: the value is the
+ * gain in 0.5 dB units, 0-9 dB over 0-18.
+ */
+int bf_gain_max_db(int mic)
+{
+	return mic < 2 ? BF_GAIN_MAX_DB : 9;
+}
+
+u8 bf_gain_raw(int mic, int db)
+{
+	int coarse, fine;
+
+	if (mic >= 2)
+		return db * 2;
+	coarse = min(db / 3, BF_GAIN_COARSE_MAX);
+	fine = db - 3 * coarse;
+	return (u8)((fine << BF_GAIN_FINE_SHIFT) | coarse);
+}
+
+/* The preamp control's value already IS the gain in dB (0..65 for the mic
+ * inputs, 0..9 for the instrument ones), and the hardware really does
+ * resolve every one of those steps - bf_gain_raw() packs it into the
+ * register's coarse and fine fields.
+ */
+static const DECLARE_TLV_DB_SCALE(bf_gain_tlv, 0, 100, 0);
+
+static int bf_gain_info(struct snd_kcontrol *kctl,
+			struct snd_ctl_elem_info *uinfo)
+{
+	uinfo->type = SNDRV_CTL_ELEM_TYPE_INTEGER;
+	uinfo->count = 1;
+	uinfo->value.integer.min = 0;
+	uinfo->value.integer.max = bf_gain_max_db(kctl->private_value);
+	uinfo->value.integer.step = 1;
+	return 0;
+}
+
+static int bf_gain_get(struct snd_kcontrol *kctl,
+		       struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
+	int mic = kctl->private_value;
+
+	guard(mutex)(&chip->mutex);
+
+	/* chip->gain[] tracks the dB; the packed register value is derived
+	 * at write time (bf_gain_raw).
+	 */
+	ucontrol->value.integer.value[0] = chip->gain[mic];
+	return 0;
+}
+
+static int bf_gain_put(struct snd_kcontrol *kctl,
+		       struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
+	int mic = kctl->private_value;
+	long db = ucontrol->value.integer.value[0];
+	u8 raw;
+	int ret = 0;
+
+	if (db < 0 || db > bf_gain_max_db(mic))
+		return -EINVAL;
+
+	guard(mutex)(&chip->mutex);
+	if (chip->shutdown)
+		return -ENODEV;
+	if (db == chip->gain[mic])
+		return 0;
+	raw = bf_gain_raw(mic, db);
+
+	ret = bf_vendor_write(chip, BF_REQ_GAIN, (u16)raw,
+			      BF_REG_GAIN + mic);
+	if (ret < 0)
+		return ret;
+	chip->gain[mic] = db;
+	return 1;
+}
+
+/* Preamp controls: phantom power, pad, instrument ref level and the
+ * four mic/instrument gains.  Registered separately from the output
+ * masters (babyface_create_masters()) since they cover a different
+ * part of the signal path (mic input, not output routing).
+ */
+int babyface_create_preamp(struct snd_usb_babyface *chip)
+{
+	struct snd_kcontrol *kctl;
+	int i, err;
+
+	/* The control name is the type and .index is the channel (0 =
+	 * Mic 1/AN1, 1 = Mic 2/AN2), the convention the companion mixer
+	 * and existing asound.state files use.
+	 */
+	for (i = 0; i < 2; i++) {
+		u16 bit = i == 0 ? BF_PREAMP_48V_MIC1 : BF_PREAMP_48V_MIC2;
+
+		kctl = snd_ctl_new1(&(struct snd_kcontrol_new){
+			.iface = SNDRV_CTL_ELEM_IFACE_MIXER,
+			.name = "Phantom Power Mic 1",
+			.index = i,
+			.info = snd_ctl_boolean_mono_info,
+			.get = bf_phantom_get,
+			.put = bf_phantom_put,
+			.private_value = bit,
+		}, chip);
+		if (!kctl)
+			return -ENOMEM;
+		err = snd_ctl_add(chip->card, kctl);
+		if (err < 0)
+			return err;
+	}
+
+	for (i = 0; i < 2; i++) {
+		u16 bit = i == 0 ? BF_PREAMP_PAD_MIC1 : BF_PREAMP_PAD_MIC2;
+
+		kctl = snd_ctl_new1(&(struct snd_kcontrol_new){
+			.iface = SNDRV_CTL_ELEM_IFACE_MIXER,
+			.name = "Pad Mic 1",
+			.index = i,
+			.info = snd_ctl_boolean_mono_info,
+			.get = bf_phantom_get,
+			.put = bf_phantom_put,
+			.private_value = bit,
+		}, chip);
+		if (!kctl)
+			return -ENOMEM;
+		err = snd_ctl_add(chip->card, kctl);
+		if (err < 0)
+			return err;
+	}
+
+	kctl = snd_ctl_new1(&(struct snd_kcontrol_new){
+		.iface = SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name = "Instrument Ref Level",
+		.info = bf_reflevel_info,
+		.get = bf_reflevel_get,
+		.put = bf_reflevel_put,
+	}, chip);
+	if (!kctl)
+		return -ENOMEM;
+	err = snd_ctl_add(chip->card, kctl);
+	if (err < 0)
+		return err;
+
+	for (i = 0; i < 4; i++) {
+		kctl = snd_ctl_new1(&(struct snd_kcontrol_new){
+			.iface = SNDRV_CTL_ELEM_IFACE_MIXER,
+			.name = "Mic 1 Capture Volume",
+			.index = i,
+			.access = SNDRV_CTL_ELEM_ACCESS_READWRITE |
+				  SNDRV_CTL_ELEM_ACCESS_TLV_READ,
+			.info = bf_gain_info,
+			.get = bf_gain_get,
+			.put = bf_gain_put,
+			.tlv.p = bf_gain_tlv,
+			.private_value = i,
+		}, chip);
+		if (!kctl)
+			return -ENOMEM;
+		err = snd_ctl_add(chip->card, kctl);
+		if (err < 0)
+			return err;
+	}
+	return 0;
+}
diff --git a/sound/usb/babyfacepro/babyfacepro.c b/sound/usb/babyfacepro/babyfacepro.c
index 6ed2ead65..f27860fae 100644
--- a/sound/usb/babyfacepro/babyfacepro.c
+++ b/sound/usb/babyfacepro/babyfacepro.c
@@ -255,7 +255,21 @@ int bf_cold_init(struct snd_usb_babyface *chip)
  */
 int babyface_restore_state(struct snd_usb_babyface *chip)
 {
-	int out, src, ret;
+	int out, src, mic, ret;
+
+	/* Preamp state + commit. */
+	ret = bf_preamp_state_write(chip);
+	if (ret < 0)
+		return ret;
+
+	/* The four input gains. */
+	for (mic = 0; mic < 4; mic++) {
+		ret = bf_vendor_write(chip, BF_REQ_GAIN,
+				      (u16)bf_gain_raw(mic, chip->gain[mic]),
+				      BF_REG_GAIN + mic);
+		if (ret < 0)
+			return ret;
+	}
 
 	/* Masters (8-bit = the real volume) + mutes. */
 	ret = bf_apply_masters(chip);
@@ -1471,7 +1485,8 @@ static int babyface_probe(struct usb_interface *intf,
 	struct snd_card *card;
 	struct snd_pcm *pcm;
 	unsigned int urbsize;
-	bool alt_set = false;
+	bool preamp_read, alt_set = false;
+	u8 st[4];
 	unsigned int slot;
 	int i, err;
 
@@ -1533,6 +1548,7 @@ static int babyface_probe(struct usb_interface *intf,
 	chip->rate = 48000;
 	chip->alt = BF_ALT_1;
 	chip->frame_bytes = 56;
+	chip->preamp = BF_PREAMP_BASE;
 	mutex_init(&chip->mutex);
 	spin_lock_init(&chip->lock);
 	atomic_set(&chip->urb_err, 0);
@@ -1582,11 +1598,42 @@ static int babyface_probe(struct usb_interface *intf,
 	}
 	alt_set = true;
 
+	/* Sync the preamp state from the 0x17 readback: byte 0 mirrors
+	 * the 48V/PAD bits and the ref level, and the unit keeps them
+	 * across power cycles.  Read it at wIndex 0, the index TotalMix
+	 * polls (a read at the write index, 0x003F, returns 0), and
+	 * before the cold init, whose 0x16 clears zero it; it is written
+	 * back after.  Boost shares -10dBV's bits and only exists in the
+	 * one-shot commit value, so it cannot be recovered here.
+	 */
+	err = bf_vendor_read(chip, BF_REQ_PREAMP, BF_REG_PREAMP_READ, st);
+	preamp_read = err >= 0;
+	if (!preamp_read) {
+		dev_dbg(&intf->dev, "preamp readback failed: %d\n", err);
+	} else {
+		chip->preamp = st[0] & (BF_PREAMP_REF_MASK |
+					BF_PREAMP_48V_MIC1 |
+					BF_PREAMP_48V_MIC2 |
+					BF_PREAMP_PAD_MIC1 |
+					BF_PREAMP_PAD_MIC2);
+		chip->ref_level[0] = chip->preamp & BF_PREAMP_REF_IN3 ?
+			BF_REF_LEVEL_4DBU : BF_REF_LEVEL_MINUS10DBV;
+		chip->ref_level[1] = chip->preamp & BF_PREAMP_REF_IN4 ?
+			BF_REF_LEVEL_4DBU : BF_REF_LEVEL_MINUS10DBV;
+	}
+
 	err = bf_cold_init(chip);
 	if (err < 0) {
 		dev_err(&intf->dev, "cold init failed: %d\n", err);
 		goto error;
 	}
+	if (preamp_read) {
+		err = bf_preamp_state_write(chip);
+		if (err < 0) {
+			dev_err(&intf->dev, "preamp restore failed: %d\n", err);
+			goto error;
+		}
+	}
 
 	/* The 0x16 clear zeroed the mixer registers: apply the factory
 	 * default routing to keep the outputs live out of the box.  alsactl
@@ -1658,6 +1705,18 @@ static int babyface_probe(struct usb_interface *intf,
 		goto error;
 	}
 
+	err = babyface_create_trim(chip);
+	if (err < 0) {
+		dev_err(&intf->dev, "phase/split/trim control creation failed: %d\n", err);
+		goto error;
+	}
+
+	err = babyface_create_preamp(chip);
+	if (err < 0) {
+		dev_err(&intf->dev, "preamp control creation failed: %d\n", err);
+		goto error;
+	}
+
 	err = snd_card_register(chip->card);
 	if (err < 0) {
 		dev_err(&intf->dev, "snd_card_register failed: %d\n", err);
diff --git a/sound/usb/babyfacepro/babyfacepro.h b/sound/usb/babyfacepro/babyfacepro.h
index 80d24b3be..3dd4c12a0 100644
--- a/sound/usb/babyfacepro/babyfacepro.h
+++ b/sound/usb/babyfacepro/babyfacepro.h
@@ -124,6 +124,52 @@
  */
 #define BF_SETTINGS_CLOCK_INTERNAL	0x0001
 
+/* Preamp state byte (0x17, wIdx 0x003F - full state, verified).  This
+ * is the write index; the state reads back at BF_REG_PREAMP_READ (a read
+ * at 0x003F returns 0).
+ * NOTE 2026-08-26 (cap_reflevel3.pcap): the 0x0C "base" is NOT a
+ * constant - it is the Instr 3/4 REF-LEVEL bits (bits 2-3, +4dBu =
+ * 0x0C set; -10dBV/Boost = clear; Boost additionally commits 0x21
+ * wVal 0x0003).  Keeping it always set = forcing the default +4dBu,
+ * which is correct for the driver (no ref-level control).
+ */
+#define BF_REG_PREAMP			0x003f
+#define BF_REG_PREAMP_READ		0x0000
+#define BF_REG_GAIN			0x0000	/* + mic 0-3 (bReq 0x1a) */
+#define BF_PREAMP_REF_4DBU		0x000c
+#define BF_PREAMP_REF_MASK		0x000c
+#define BF_PREAMP_REF_IN3		0x0004	/* IN3 at +4dBu */
+#define BF_PREAMP_REF_IN4		0x0008	/* IN4 at +4dBu */
+#define BF_PREAMP_BASE			BF_PREAMP_REF_4DBU
+#define BF_PREAMP_48V_MIC1		0x0001
+#define BF_PREAMP_48V_MIC2		0x0002
+#define BF_PREAMP_PAD_MIC1		0x0010
+#define BF_PREAMP_PAD_MIC2		0x0020
+
+/* Ref Level (Instr 3/4) - PROTOCOL.md "Ref level (Instr 3/4) - LABELED"
+ * (cap_reflevel2.pcap, hardware-verified), one per input, as RME's
+ * driver writes them.  +4dBu is bit 2 of the preamp byte for IN3 and bit 3
+ * for IN4 (TotalMix FX with the pair split writes 0x0008 for IN3 alone
+ * at -10dBV); Boost shares -10dBV's bits and is set by the 0x21 commit
+ * value, bit 0 for IN3 and bit 1 for IN4 (measured on a Pro FS: each bit
+ * raises only its own input's noise floor, by 9 dB).  The commit is not
+ * a persisted register bit, so it must be tracked host-side
+ * (chip->ref_level[]) and re-asserted on every preamp write, not just
+ * the one that engaged it (see bf_preamp_state_write).
+ */
+#define BF_REF_LEVEL_4DBU		0
+#define BF_REF_LEVEL_MINUS10DBV		1
+#define BF_REF_LEVEL_BOOST		2
+
+/* Preamp gain: 0-65 dB in 1 dB steps, packed coarse/fine (see the
+ * gain-scale comment above bf_gain_max_db).
+ */
+#define BF_GAIN_MAX_DB			65
+/* Mic gain is packed: bits 0-4 coarse (3 dB), bits 5-7 the 0-2 dB rest. */
+#define BF_GAIN_COARSE_MASK		0x1f
+#define BF_GAIN_COARSE_MAX		20
+#define BF_GAIN_FINE_SHIFT		5
+
 /* Register addresses (masters + crosspoint matrix). */
 #define BF_REG_MASTER_16		0x03e0	/* + 2*out (bReq 0x12) */
 #define BF_REG_MASTER_8			0x0004	/* + 2*out (bReq 0x1a) */
@@ -265,6 +311,28 @@ struct snd_usb_babyface {
 	u16 master[6][2];		/* cached masters, in BF_MASTER_STEP_* */
 	bool muted[6];
 	u16 xpoint[6][14][2];		/* cached crosspoints (out, src, L/R) */
+	u16 preamp;			/* 48V/PAD bits, base 0x0c */
+	u8 gain[4];			/* preamp gain in dB 0-65/9 (raw derived
+					 * at write: mic packed coarse/fine,
+					 * instr 0.5 dB/step)
+					 */
+	bool phase[4];			/* polarity invert, AN1-4 (bf_sources 0-3);
+					 * xpoint[][0..3][0] stays the PLAIN
+					 * value, only the wire write is
+					 * negated, in the crosspoint write
+					 * path (bf_mono_cell).
+					 */
+	int trim[4];			/* Trim (T), dB (-65..+6), AN1-4;
+					 * one value per pair, so both
+					 * entries of a pair are kept equal;
+					 * scales the cached crosspoints on
+					 * the wire (bf_mono_cell).
+					 */
+	int ref_level[2];		/* IN3, IN4 ref level, each one of
+					 * the BF_REF_LEVEL_* values
+					 * (0 = +4dBu, the default)
+					 */
+	struct snd_kcontrol *trim_kctl[4]; /* for snd_ctl_notify */
 };
 
 struct bf_rate {
@@ -301,5 +369,12 @@ int bf_xpoint_write(struct snd_usb_babyface *chip, int out, int src,
 		    u16 l, u16 r);
 int babyface_create_masters(struct snd_usb_babyface *chip);
 int babyface_create_xpoints(struct snd_usb_babyface *chip);
+int babyface_create_trim(struct snd_usb_babyface *chip);
+int babyface_create_preamp(struct snd_usb_babyface *chip);
+int bf_preamp_state_write(struct snd_usb_babyface *chip);
+int bf_phase_apply(struct snd_usb_babyface *chip, int mic, bool invert);
+int bf_trim_apply(struct snd_usb_babyface *chip, int mic);
+int bf_gain_max_db(int mic);
+u8 bf_gain_raw(int mic, int db);
 
 #endif /* __BABYFACEPRO_H */
-- 
2.56.1

