Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86742606A31D
	for <alsa-devel@archiver.kernel.org>; Wed,  9 Dec 2026 21:02:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=Q6BnrdaB
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id A2B6D601F8;
	Wed,  9 Dec 2026 22:02:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz A2B6D601F8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796850176;
	bh=jAwruEAjGn/Pb6MKcTp9rn6R60IwpeYtpKzbbRDihMQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=Q6BnrdaBLJR6/poxoz0FZfKYDa18mIbzfoMWhsed2WcjzRkCrZ6aWHUszBp/w6cIZ
	 UcIoUomchBUYC3BReYW/kLEX69NIYmvvaZTaklQ0Q22Z/R4xbSACTQKh2ZxzwNJHtx
	 Y6mI9m23u9Vc3nxRl8EIJLcuMA1XKPb6GQc1gx/Y=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D7EF6F80765; Wed,  9 Dec 2026 22:01:54 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 6AB01F8076B;
	Wed,  9 Dec 2026 22:01:54 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 80744F80518; Wed,  9 Dec 2026 18:29:26 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796837359;
	b=C9HV9LkTDKZiameYwDrerj0jgdAo6PljWCywa522TQKgNudQd1MqgaPLi0g5yvgXf9Yo
	 HerRdsbLg6DNPJgP0UUJWM9S7BONdgjp2JclFFDWLmGm8ZTh83B36QL+ND3ftnfP+UeCr
	 UmX2gLsgm2s0laJ6iIZc728R+mMIriDv5yyBPyNP79JvpjQXDp9QMP/X9djZZBpy6FPhn
	 HESjZsNhvHxG1v0dsw6/TmTPjgHiseE5mb82KuPMIdGgIUZWQ8+d5jEB0tvQLV881wqdF
	 d7HR/NGkQuA1Uwdg6xqJjVi1hc2EIH48owQyt2Zw/c+KCxf+JDkNBN5NHdloykSSFQA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796837359;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=jAwruEAjGn/Pb6MKcTp9rn6R60IwpeYtpKzbbRDihMQ=;
	b=eKhyA+MTl0pSvec1/LvrDFEldIQA1CyaHV5JUU+aU/nMXgFiOyGMJxzcH9db3OYN3se1
	 k/J7VirYDFcYUBXcMlineKG2K/JnH+Yfw4BWXBkvSAWTn2BGlgI5RwD6obdidAqaHkj2N
	 O2TCu9rAK9rvSUdvP967YGoDugLRE+z4viiSuzH/sBQpfTORe/AgV/4OZwcnm2bXVZ40r
	 mFNz7O2JUPUafYjn+ov0V31e3tI2aGRzop0T01OoZtZ3wqkF0Av7xspGDv2iL3XM03F+o
	 qzTM2mUeAu00bFAERSmGV3vKUIw3jgZSNTPq91Uvlbh4sfSORmnfSYzkkhMxiebblmA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id CCA89F805C6
	for <alsa-devel@alsa-project.org>; Wed,  9 Dec 2026 18:29:18 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz CCA89F805C6
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4c84abcb7bdso750901f8f.1
        for <alsa-devel@alsa-project.org>;
 Wed, 09 Dec 2026 09:29:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837358; x=1797442158;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HAgW7A7z6nNor6+NzitHga0yHXV4vz5Wp4a4xZPwQCA=;
        b=XCDvvjA0myIyZDWpKxv9l37mFhKOZMqzS25N+ICla4Tp4Iy903QQQBWgdvG3pYm36l
         LPvEvsrJAWGd1qCdf6nwBjRUy9Vu++TmJgvGZQy3lsvcYogC0B/0oakf9QXk3qcfdxhu
         0Q73ssiHPzrkexSgggP+B5qeyyZ+guKBZLfVUXLvkaVUDbpw9xSF0xFdlBhyp/LQQA6U
         H40A4FWDuu+IOa9CCAuZjNHmlMBlTP8MkaNzjGGqLHHMceB4/vuvjTPmtnGlsay++Yjn
         xCv6Persg3dB9LRMn4/Uti4XFpyqbOy8XFx6m7Miyvap203tvShpBx9BtK8mVF4UVBJ7
         5QsQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFiz9DrvWh2ugSOAEH4jHkl2OLfLoWxfT6OCNV46UhFPo8rrWV16DhciWyWFwz+BmuEaXzQ3THRR83f@alsa-project.org
X-Gm-Message-State: AB4q+uEKL0qb6TIycBWd7ze1wZSsk/Cd9ImGNfOPif+M+nXMyjLXGUoH
	8U0Mbe2SZOQJsaZ1Npj6Qh4orwh7B2kunxyHl+/smpGStjplrqYJt4tK
X-Gm-Gg: AZFdTZc7VJH8XCB/cLRng2qq/LwV7e/ptjmL2+3sBAooSPEAod1rB2OheUrx5+58myN
	+Y7udlZd/xkKbmy7w6v1XsesUDVEjEU8BKF+7qkrQ9vtJ2FxKXSxKPCNJZaz73Rpj9BflFHOV/g
	ysXApAgnmYtzuSsbk8eEq+jkdHDm3GhlGoZtETq8h+n+UBvwNc1euG+zNQMl9Hkf2XlFTPUUMxd
	nc7/Q5PrSEFiYiUQcyZneH/uaS6TSso4ThhGAp8dPtB6X++a1RZlM+Bnp12U2CHJV4NMAnyJZd8
	8PC8d8Tz5ODguDAncjSE5unOStFAWCc3vjTCaklkxKd3Nmj9Y4CQ+TBG1bLzWT7eNAYLg9gD9LV
	lbpymK6YIjFpRe59xcVorFyDxtVJ7VD5uFv+CL85Pupjwb8E22OD41vprEr/HMgpfpmvVIpG7Yn
	HjVXAmY9A6bwmCiSa2UZZU/1YR1gBg+HXB+Ja+Gk2Bkz0MUIMDEwUMPJGe8CpxeEHt0zVigzsfV
	ROWIKRh0/AXj+fy0zg6vnLrfOTQsxI3LjEyxJ4T4nm8mjOTKvUIoJzCLO9hJzAZRS2ih7/G0mZX
	2K6bdaIq6fcOutUHXV4T6CCnOwbjO18h2nSaA2ZlggNbJoKlfqy1Mr8L/Cd/U98ZEy+MXT20Gmx
	69Hn65zwLcB662slXBbvOl/dqaHsyC6+wHzH1TSY/ke9CT/Zap+KTXcTdfUaT4bTWcRa/3HMSiA
	==
X-Received: by 2002:a05:6000:2506:b0:4a7:1428:13dd with SMTP id
 ffacd0b85a97d-4e046700a68mr7022641f8f.21.1796837357627;
        Wed, 09 Dec 2026 09:29:17 -0800 (PST)
Received: from cachyos (2a01cb0c82caf900a186612f304bfea5.ipv6.abo.wanadoo.fr.
 [2a01:cb0c:82ca:f900:a186:612f:304b:fea5])
        by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e02a6188edsm7545440f8f.59.2026.12.09.09.29.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:29:17 -0800 (PST)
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
Subject: [PATCH v9 4/8] ALSA: usb: babyfacepro: add routing flags and
 varispeed pitch
Date: Wed,  9 Dec 2026 18:28:57 +0100
Message-ID: <20261209172901.61994-5-ismail@ismailbahloul.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209172901.61994-1-ismail@ismailbahloul.com>
References: <20261209172901.61994-1-ismail@ismailbahloul.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-MailFrom: i.bahloul01@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: OUGXWEAPKV4M5T5DWJHCUKTL5TABLBIG
X-Message-ID-Hash: OUGXWEAPKV4M5T5DWJHCUKTL5TABLBIG
X-Mailman-Approved-At: Wed, 09 Dec 2026 20:58:58 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/OUGXWEAPKV4M5T5DWJHCUKTL5TABLBIG/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Add loopback, AN 1>2, the sample clock source, the AN1/2 input link,
the MS processor, DIM, the width of each stereo source, FX send and
the varispeed pitch.  The
clock source is not a register write: it is a bit of the host settings
word sent with the keepalive, so bf_settings_write() now composes that
word from the tracked state.  The optical output's format is a second
bit of that word: "Optical Out Format" switches the port between ADAT
(the default) and S/PDIF, and the bit follows every settings write.

bf_state_apply_flags() re-applies this state on top of a restored
crosspoint state, and probe also runs it after writing the power-on
default, since the cold init cleared the flag registers.

DIM takes 20 dB off the current Phones level, as TotalMix FX does,
and a Phones master change made while DIM is engaged moves the level
DIM releases back to.  The MS processor mutes AN2 in the AN1/2 and
PH3/4 mixes through the crosspoint write path, like phase and trim.
Width belongs to a stereo source: "<source> Width" (-100..100, 100 is
plain stereo) rewrites its four crosspoints in every output it feeds,
each output side taking (1 + w) / 2 of that side's level from the
source's own channel and (1 - w) / 2 from the other one.

Signed-off-by: Ismaïl Bahloul <ismail@ismailbahloul.com>
---
 sound/usb/babyfacepro/babyfacepro-ctl.c | 896 ++++++++++++++++++++++--
 sound/usb/babyfacepro/babyfacepro.c     | 107 ++-
 sound/usb/babyfacepro/babyfacepro.h     |  36 +-
 3 files changed, 961 insertions(+), 78 deletions(-)

diff --git a/sound/usb/babyfacepro/babyfacepro-ctl.c b/sound/usb/babyfacepro/babyfacepro-ctl.c
index 095d577f0..8335b10a7 100644
--- a/sound/usb/babyfacepro/babyfacepro-ctl.c
+++ b/sound/usb/babyfacepro/babyfacepro-ctl.c
@@ -10,8 +10,10 @@
  * state persistence, card lifecycle).
  */
 #include <linux/log2.h>
+#include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/string.h>
 #include <linux/unaligned.h>
 #include <linux/usb.h>
 #include <linux/workqueue.h>
@@ -213,6 +215,8 @@ int babyface_write_default_mixer(struct snd_usb_babyface *chip)
 	 * on both = mono).  The "cross" registers (L-reg idx_r / R-reg
 	 * idx_l) are cleared.
 	 */
+	for (src = 0; src < 14; src++)
+		chip->xwidth[src] = BF_WIDTH_STEREO;
 	for (out = 0; out < 6; out++) {
 		for (src = 0; src < 14; src++) {
 			/* Only the playback channels are routed out of the
@@ -237,7 +241,9 @@ int babyface_write_default_mixer(struct snd_usb_babyface *chip)
 			chip->xpoint[out][src][1] = level;
 		}
 
-	/* Host settings word (clock source Internal). */
+	/* Host settings word - composed from tracked state (clock defaults
+	 * to Internal, chip->clock_optical is zero-initialized).
+	 */
 	return bf_settings_write(chip);
 }
 
@@ -307,6 +313,34 @@ static int bf_master_get(struct snd_kcontrol *kctl,
 	return 0;
 }
 
+/* DIM takes 20 dB off the current level, as TotalMix does: with the
+ * Phones master at -10 dB it writes the -30 dB pair (0xb7 / 0x0103),
+ * at -21.8 dB the -41.8 dB pair.  It never mutes: a level within 20 dB
+ * of the bottom goes to the bottom step.
+ */
+static u16 bf_dim_step(u16 step)
+{
+	return step > BF_DIM_STEPS ? step - BF_DIM_STEPS : 1;
+}
+
+/* The two master registers to put on the wire.  The cache keeps the
+ * real volume and every writer derives the wire value from it the same
+ * way: mute wins, then DIM.
+ */
+static u8 bf_out_reg8(bool muted, bool dim, u16 step)
+{
+	if (muted)
+		return BF_MASTER_MUTE;
+	return bf_master_reg8(dim ? bf_dim_step(step) : step);
+}
+
+static u16 bf_out_reg16(bool muted, bool dim, u16 step)
+{
+	if (muted)
+		return 0;
+	return bf_master_reg16(dim ? bf_dim_step(step) : step);
+}
+
 static int bf_master_put(struct snd_kcontrol *kctl,
 			 struct snd_ctl_elem_value *ucontrol)
 {
@@ -314,7 +348,8 @@ static int bf_master_put(struct snd_kcontrol *kctl,
 	int out = bf_master_out[kctl->private_value];
 	long nl = ucontrol->value.integer.value[0];
 	long nr = ucontrol->value.integer.value[1];
-	u16 l, r, wire_l, wire_r;
+	bool muted, dim;
+	u16 l, r;
 	int ret = 0;
 
 	/* Reject anything outside the declared range, so the registers and
@@ -334,31 +369,38 @@ static int bf_master_put(struct snd_kcontrol *kctl,
 	if (l == chip->master[out][0] && r == chip->master[out][1])
 		return 0;
 
-	wire_l = chip->muted[out] ? 0 : l;
-	wire_r = chip->muted[out] ? 0 : r;
+	muted = chip->muted[out];
+	dim = out == 1 && chip->dim;
 
 	/* Both registers, as TotalMix writes them: the 8-bit is the analog
 	 * level, the 16-bit the digital one.
 	 */
-	ret = bf_vendor_write(chip, BF_REQ_GAIN, bf_master_reg8(wire_l),
+	ret = bf_vendor_write(chip, BF_REQ_GAIN, bf_out_reg8(muted, dim, l),
 			      BF_REG_MASTER_8 + 2 * out);
 	if (ret < 0)
 		return ret;
-	ret = bf_vendor_write(chip, BF_REQ_GAIN, bf_master_reg8(wire_r),
+	ret = bf_vendor_write(chip, BF_REQ_GAIN, bf_out_reg8(muted, dim, r),
 			      BF_REG_MASTER_8 + 2 * out + 1);
 	if (ret < 0)
 		return ret;
-	ret = bf_vendor_write(chip, BF_REQ_CROSSPOINT, bf_master_reg16(wire_l),
+	ret = bf_vendor_write(chip, BF_REQ_CROSSPOINT,
+			      bf_out_reg16(muted, dim, l),
 			      BF_REG_MASTER_16 + 2 * out);
 	if (ret < 0)
 		return ret;
-	ret = bf_vendor_write(chip, BF_REQ_CROSSPOINT, bf_master_reg16(wire_r),
+	ret = bf_vendor_write(chip, BF_REQ_CROSSPOINT,
+			      bf_out_reg16(muted, dim, r),
 			      BF_REG_MASTER_16 + 2 * out + 1);
 	if (ret < 0)
 		return ret;
 
 	chip->master[out][0] = l;
 	chip->master[out][1] = r;
+	/* A Phones change while DIM is engaged re-bases the restore point. */
+	if (chip->dim && out == 1) {
+		chip->dim_saved[0] = l;
+		chip->dim_saved[1] = r;
+	}
 	return 1;
 }
 
@@ -379,6 +421,7 @@ static int bf_mute_put(struct snd_kcontrol *kctl,
 	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
 	int out = bf_master_out[kctl->private_value];
 	bool muted = !ucontrol->value.integer.value[0];
+	bool dim;
 	int ret = 0;
 
 	guard(mutex)(&chip->mutex);
@@ -387,48 +430,31 @@ static int bf_mute_put(struct snd_kcontrol *kctl,
 	if (muted == chip->muted[out])
 		return 0;
 
-	if (muted) {
-		ret = bf_vendor_write(chip, BF_REQ_GAIN, BF_MASTER_MUTE,
-				      BF_REG_MASTER_8 + 2 * out);
-		if (ret < 0)
-			return ret;
-		ret = bf_vendor_write(chip, BF_REQ_GAIN, BF_MASTER_MUTE,
-				      BF_REG_MASTER_8 + 2 * out + 1);
-		if (ret < 0)
-			return ret;
-		ret = bf_vendor_write(chip, BF_REQ_CROSSPOINT, 0x0000,
-				      BF_REG_MASTER_16 + 2 * out);
-		if (ret < 0)
-			return ret;
-		ret = bf_vendor_write(chip, BF_REQ_CROSSPOINT, 0x0000,
-				      BF_REG_MASTER_16 + 2 * out + 1);
-		if (ret < 0)
-			return ret;
-	} else {
-		/* Unmute restores the cached volume (TotalMix keeps the
-		 * pre-mute fader value host-side), 8-bit + 16-bit.
-		 */
-		ret = bf_vendor_write(chip, BF_REQ_GAIN,
-				      bf_master_reg8(chip->master[out][0]),
-				      BF_REG_MASTER_8 + 2 * out);
-		if (ret < 0)
-			return ret;
-		ret = bf_vendor_write(chip, BF_REQ_GAIN,
-				      bf_master_reg8(chip->master[out][1]),
-				      BF_REG_MASTER_8 + 2 * out + 1);
-		if (ret < 0)
-			return ret;
-		ret = bf_vendor_write(chip, BF_REQ_CROSSPOINT,
-				      bf_master_reg16(chip->master[out][0]),
-				      BF_REG_MASTER_16 + 2 * out);
-		if (ret < 0)
-			return ret;
-		ret = bf_vendor_write(chip, BF_REQ_CROSSPOINT,
-				      bf_master_reg16(chip->master[out][1]),
-				      BF_REG_MASTER_16 + 2 * out + 1);
-		if (ret < 0)
-			return ret;
-	}
+	dim = out == 1 && chip->dim;
+
+	/* TotalMix keeps the pre-mute fader value host-side, so unmute
+	 * restores it; mute is the 8-bit mute code and a zero 16-bit.
+	 */
+	ret = bf_vendor_write(chip, BF_REQ_GAIN,
+			      bf_out_reg8(muted, dim, chip->master[out][0]),
+			      BF_REG_MASTER_8 + 2 * out);
+	if (ret < 0)
+		return ret;
+	ret = bf_vendor_write(chip, BF_REQ_GAIN,
+			      bf_out_reg8(muted, dim, chip->master[out][1]),
+			      BF_REG_MASTER_8 + 2 * out + 1);
+	if (ret < 0)
+		return ret;
+	ret = bf_vendor_write(chip, BF_REQ_CROSSPOINT,
+			      bf_out_reg16(muted, dim, chip->master[out][0]),
+			      BF_REG_MASTER_16 + 2 * out);
+	if (ret < 0)
+		return ret;
+	ret = bf_vendor_write(chip, BF_REQ_CROSSPOINT,
+			      bf_out_reg16(muted, dim, chip->master[out][1]),
+			      BF_REG_MASTER_16 + 2 * out + 1);
+	if (ret < 0)
+		return ret;
 	chip->muted[out] = muted;
 	return 1;
 }
@@ -446,8 +472,17 @@ static u16 bf_xpoint_top(int src)
 	return src < BF_SRC_STEREO ? BF_FADER_TOP : BF_FADER_STEREO_TOP;
 }
 
+/* (1 + w) / 2 of a level, w in hundredths (-100..100), rounded: 0x2000
+ * at w = 98 gives 0x1fae and its complement 0x0052, as TotalMix writes.
+ */
+static u16 bf_width_part(u16 level, int w)
+{
+	return (u16)(((u32)level * (u32)(100 + w) + 100) / 200);
+}
+
 /* What a mono input's (AN1-4) crosspoint carries on the wire for the
  * level the mixer set, on side `left` (the L register) or not:
+ *  - an engaged MS processor mutes AN2 in the AN1/2 and PH3/4 blocks;
  *  - the pair's Trim scales the level in every output's mix (the DSP
  *    applies it globally, PROTOCOL.md "Trim"), as TotalMix's
  *    fader x trim;
@@ -455,7 +490,7 @@ static u16 bf_xpoint_top(int src)
  *    cell staying zero (cap_ms2 writes 0x0000, not 0xffff).
  * The cache (chip->xpoint) keeps the mixer's own level either way.
  * Every write of a mono input's cell goes through here (the crosspoint
- * write, the panel wheel), so faders, Trim, phase and the state
+ * write, the panel wheel), so faders, Trim, MS, phase and the state
  * restore all agree, and nothing is written behind the cache.
  *
  * The cells are linear (0x16a0 = 0 dB), so the trim is the master
@@ -470,7 +505,9 @@ static u16 bf_mono_cell(struct snd_usb_babyface *chip, int out, int src,
 
 	if (src >= BF_SRC_STEREO)
 		return level;
-	if (chip->trim[src]) {
+	if (chip->ms_proc && src == 1 && out <= 1) {
+		v = 0;
+	} else if (chip->trim[src]) {
 		v = (v * bf_master_16bit(chip->trim[src] * 2) +
 		     BF_MASTER_0DB / 2) / BF_MASTER_0DB;
 		v = min_t(u32, v, BF_FADER_TOP);
@@ -502,15 +539,38 @@ int bf_xpoint_write(struct snd_usb_babyface *chip, int out, int src,
 	const struct bf_source *s = &bf_sources[src];
 	u16 base_l = BF_REG_XPOINT_BASE_L + BF_REG_XPOINT_STRIDE * out;
 	u16 base_r = BF_REG_XPOINT_BASE_R + BF_REG_XPOINT_STRIDE * out;
-	int ret;
+	int w, ret;
 
-	ret = bf_vendor_write(chip, BF_REQ_CROSSPOINT,
-			      bf_mono_cell(chip, out, src, l, true),
+	if (src < BF_SRC_STEREO) {
+		ret = bf_vendor_write(chip, BF_REQ_CROSSPOINT,
+				      bf_mono_cell(chip, out, src, l, true),
+				      base_l + s->idx_l);
+		if (ret < 0)
+			return ret;
+		return bf_vendor_write(chip, BF_REQ_CROSSPOINT,
+				       bf_mono_cell(chip, out, src, r, false),
+				       base_r + s->idx_r);
+	}
+
+	/* A stereo source's width, as TotalMix FX writes it: each output
+	 * side takes that side's level, (1 + w) / 2 of it from the source's
+	 * own channel and (1 - w) / 2 from the other one.  At +1.00 the
+	 * cross terms are 0.  In the order TotalMix sends them.
+	 */
+	w = chip->xwidth[src];
+	ret = bf_vendor_write(chip, BF_REQ_CROSSPOINT, bf_width_part(l, w),
 			      base_l + s->idx_l);
 	if (ret < 0)
 		return ret;
-	return bf_vendor_write(chip, BF_REQ_CROSSPOINT,
-			       bf_mono_cell(chip, out, src, r, false),
+	ret = bf_vendor_write(chip, BF_REQ_CROSSPOINT, bf_width_part(r, -w),
+			      base_r + s->idx_l);
+	if (ret < 0)
+		return ret;
+	ret = bf_vendor_write(chip, BF_REQ_CROSSPOINT, bf_width_part(l, -w),
+			      base_l + s->idx_r);
+	if (ret < 0)
+		return ret;
+	return bf_vendor_write(chip, BF_REQ_CROSSPOINT, bf_width_part(r, w),
 			       base_r + s->idx_r);
 }
 
@@ -663,20 +723,15 @@ int babyface_create_masters(struct snd_usb_babyface *chip)
 	return 0;
 }
 
-int bf_preamp_state_write(struct snd_usb_babyface *chip)
+/* Boost's 0x21 commit value (bit 0 IN3, bit 1 IN4) is NOT a persisted register bit -
+ * PROTOCOL.md's "Ref level" section found it only in the one-shot 0x21
+ * value alongside the 0x17 state write, so it has to be re-sent
+ * alongside EVERY preamp write (phantom/PAD toggles, AN 1>2, link and
+ * the state replay included), or Boost would silently degrade to plain
+ * -10dBV the next time anything else touches this shared byte.
+ */
+int bf_preamp_commit(struct snd_usb_babyface *chip)
 {
-	int ret;
-
-	ret = bf_vendor_write(chip, BF_REQ_PREAMP, chip->preamp, BF_REG_PREAMP);
-	if (ret < 0)
-		return ret;
-	/* Boost's 0x21 commit value (0x0003) is NOT a persisted register
-	 * bit - PROTOCOL.md's "Ref level" section found it only in the
-	 * one-shot 0x21 value alongside the 0x17 state write, so it has
-	 * to be re-sent alongside EVERY preamp write (phantom/PAD toggles
-	 * included), or Boost would silently degrade to plain -10dBV the
-	 * next time anything else touches this shared byte.
-	 */
 	u16 boost = 0;
 	int i;
 
@@ -686,6 +741,16 @@ int bf_preamp_state_write(struct snd_usb_babyface *chip)
 	return bf_vendor_write(chip, BF_REQ_PREAMP_COMMIT, boost, 0x0000);
 }
 
+int bf_preamp_state_write(struct snd_usb_babyface *chip)
+{
+	int ret;
+
+	ret = bf_vendor_write(chip, BF_REQ_PREAMP, chip->preamp, BF_REG_PREAMP);
+	if (ret < 0)
+		return ret;
+	return bf_preamp_commit(chip);
+}
+
 /* Phase (polarity) invert (AN1-4 only, PROTOCOL.md "Phase toggle",
  * hardware-verified 2026-08-23): NEGATE (bitwise NOT, not two's
  * complement) the L crosspoint register on every output pair's block.
@@ -1264,3 +1329,694 @@ int babyface_create_preamp(struct snd_usb_babyface *chip)
 	}
 	return 0;
 }
+
+static int bf_pitch_info(struct snd_kcontrol *kctl,
+			 struct snd_ctl_elem_info *uinfo)
+{
+	uinfo->type = SNDRV_CTL_ELEM_TYPE_INTEGER;
+	uinfo->count = 1;
+	uinfo->value.integer.min = -50;		/* -5.0 % */
+	uinfo->value.integer.max = 50;		/* +5.0 % */
+	uinfo->value.integer.step = 1;		/* 0.1 % */
+	return 0;
+}
+
+static int bf_pitch_get(struct snd_kcontrol *kctl,
+			struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
+
+	ucontrol->value.integer.value[0] = chip->pitch;
+	return 0;
+}
+
+static int bf_pitch_put(struct snd_kcontrol *kctl,
+			struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
+	long np = ucontrol->value.integer.value[0];
+	int p, ret = 0;
+
+	if (np < -50 || np > 50)
+		return -EINVAL;
+	p = np;
+
+	guard(mutex)(&chip->mutex);
+	if (chip->shutdown)
+		return -ENODEV;
+	if (p == chip->pitch)
+		return ret;
+
+	/* The DDS quad is a ratio on top of the family rate, the same at
+	 * every sample rate; bf_pitch_write() sends it with the settings
+	 * keepalive that commits it.
+	 */
+	ret = bf_pitch_write(chip, p);
+	if (ret < 0)
+		return ret;
+	chip->pitch = p;
+	return 1;
+}
+
+static int bf_loopback_get(struct snd_kcontrol *kctl,
+			   struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
+	int out = kctl->private_value;
+
+	ucontrol->value.integer.value[0] = chip->loopback[out];
+	return 0;
+}
+
+/* Write the full 30-channel loopback map: pair (2*out, 2*out+1) at
+ * `on` (0x0001/0x0000), all other channels cleared - exactly what
+ * TotalMix sends on every loopback toggle (cap_loopback2.pcap).  The
+ * full-map write is also the reliable OFF (the old per-pair write
+ * sometimes failed to disengage on the hardware).
+ */
+int bf_loopback_write_map(struct snd_usb_babyface *chip, int out,
+			  bool on)
+{
+	int ch, ret;
+
+	for (ch = 0; ch < BF_LOOPBACK_CHANNELS; ch++) {
+		u16 val = (on && (ch == out * 2 || ch == out * 2 + 1))
+			  ? 0x0001 : 0x0000;
+
+		ret = bf_vendor_write(chip, BF_REQ_LOOPBACK, val, ch);
+		if (ret < 0)
+			return ret;
+	}
+	return 0;
+}
+
+static int bf_loopback_put(struct snd_kcontrol *kctl,
+			   struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
+	int out = kctl->private_value;
+	bool on = ucontrol->value.integer.value[0];
+	int prev = -1, notify = -1;
+	int i, ret = 0;
+
+	scoped_guard(mutex, &chip->mutex) {
+		if (chip->shutdown)
+			return -ENODEV;
+		if (on == chip->loopback[out])
+			return 0;
+		for (i = 0; i < 6; i++)
+			if (chip->loopback[i])
+				prev = i;
+		ret = bf_loopback_write_map(chip, out, on);
+		if (ret < 0)
+			return ret;
+		/* Single-active model (TotalMix writes one pair at 0x0001,
+		 * the rest 0x0000): toggling one output clears the others.
+		 * The cleared one did not get its own put(), so tell user
+		 * space.
+		 */
+		memset(chip->loopback, 0, sizeof(chip->loopback));
+		chip->loopback[out] = on;
+		if (on && prev >= 0 && prev != out)
+			notify = prev;
+		ret = 1;
+	}
+	if (notify >= 0 && chip->loopback_kctl[notify])
+		snd_ctl_notify(chip->card, SNDRV_CTL_EVENT_MASK_VALUE,
+			       &chip->loopback_kctl[notify]->id);
+	return ret;
+}
+
+static int bf_an12_get(struct snd_kcontrol *kctl,
+		       struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
+
+	ucontrol->value.integer.value[0] = chip->an12;
+	return 0;
+}
+
+static int bf_an12_put(struct snd_kcontrol *kctl,
+		       struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
+	bool an12 = ucontrol->value.integer.value[0];
+	u16 v;
+	int ret = 0;
+
+	guard(mutex)(&chip->mutex);
+	if (chip->shutdown)
+		return -ENODEV;
+	if (an12 == chip->an12)
+		return 0;
+	v = (chip->linked ? 0x0400 : 0x0000) | (an12 ? 0x1000 : 0x0000);
+	ret = bf_vendor_write(chip, BF_REQ_PREAMP, v, 0x1000);
+	if (ret < 0)
+		return ret;
+	ret = bf_preamp_commit(chip);
+	if (ret < 0)
+		return ret;
+	chip->an12 = an12;
+	return 1;
+}
+
+/* Clock source (PROTOCOL.md "Clock source / no-lock state",
+ * hardware-verified 2026-08-22, clktest.c): NOT a register write at
+ * all - only the BF_REG_KEEPALIVE_SETTINGS word changes (bit 2 =
+ * Optical). Matches the naming TuxMix's ALSA backend already looks
+ * for ("Sample Clock Source", the same name found on the stock
+ * snd-usb-audio Class-Compliant driver) so it picks this control up
+ * with zero changes on that side.
+ */
+static const char *const bf_clock_texts[] = {
+	"Internal", "Optical In", NULL
+};
+
+static int bf_clock_info(struct snd_kcontrol *kctl,
+			 struct snd_ctl_elem_info *uinfo)
+{
+	return snd_ctl_enum_info(uinfo, 1, 2, bf_clock_texts);
+}
+
+static int bf_clock_get(struct snd_kcontrol *kctl,
+			struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
+
+	ucontrol->value.enumerated.item[0] = chip->clock_optical ? 1 : 0;
+	return 0;
+}
+
+static int bf_clock_put(struct snd_kcontrol *kctl,
+			struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
+	unsigned int item = ucontrol->value.enumerated.item[0];
+	bool optical;
+	int ret = 0;
+
+	if (item > 1)
+		return -EINVAL;
+	optical = item;
+
+	guard(mutex)(&chip->mutex);
+	if (chip->shutdown)
+		return -ENODEV;
+	if (optical == chip->clock_optical)
+		return 0;
+	chip->clock_optical = optical;
+	ret = bf_settings_write(chip);
+	if (ret < 0) {
+		chip->clock_optical = !optical;
+		return ret;
+	}
+	return 1;
+}
+
+/* Optical Out format: bit 10 of the same BF_REG_KEEPALIVE_SETTINGS
+ * word (PROTOCOL.md, LINUX-VALIDATION.md section 7).  The single optical
+ * port carries ADAT by default; S/PDIF mode uses only AS1/2.  Like the
+ * clock source, this is not a register write of its own.
+ */
+static const char *const bf_optical_texts[] = {
+	"ADAT", "S/PDIF", NULL
+};
+
+static int bf_optical_info(struct snd_kcontrol *kctl,
+			   struct snd_ctl_elem_info *uinfo)
+{
+	return snd_ctl_enum_info(uinfo, 1, 2, bf_optical_texts);
+}
+
+static int bf_optical_get(struct snd_kcontrol *kctl,
+			  struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
+
+	ucontrol->value.enumerated.item[0] = chip->optical_spdif ? 1 : 0;
+	return 0;
+}
+
+static int bf_optical_put(struct snd_kcontrol *kctl,
+			  struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
+	unsigned int item = ucontrol->value.enumerated.item[0];
+	bool spdif;
+	int ret = 0;
+
+	if (item > 1)
+		return -EINVAL;
+	spdif = item;
+
+	guard(mutex)(&chip->mutex);
+	if (chip->shutdown)
+		return -ENODEV;
+	if (spdif == chip->optical_spdif)
+		return 0;
+	chip->optical_spdif = spdif;
+	ret = bf_settings_write(chip);
+	if (ret < 0) {
+		chip->optical_spdif = !spdif;
+		return ret;
+	}
+	return 1;
+}
+
+static int bf_link_get(struct snd_kcontrol *kctl,
+		       struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
+
+	ucontrol->value.integer.value[0] = chip->linked;
+	return 0;
+}
+
+static int bf_link_put(struct snd_kcontrol *kctl,
+		       struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
+	bool linked = ucontrol->value.integer.value[0];
+	u16 v;
+	int ret = 0;
+
+	guard(mutex)(&chip->mutex);
+	if (chip->shutdown)
+		return -ENODEV;
+	if (linked == chip->linked)
+		return 0;
+	v = (linked ? 0x0400 : 0x0000) | (chip->an12 ? 0x1000 : 0x0000);
+	ret = bf_vendor_write(chip, BF_REQ_PREAMP, v, 0x1000);
+	if (ret < 0)
+		return ret;
+	ret = bf_preamp_commit(chip);
+	if (ret < 0)
+		return ret;
+	chip->linked = linked;
+	return 1;
+}
+
+/* AN2's cells in the AN1/2 and PH3/4 blocks, from the cache. */
+static int bf_ms_write(struct snd_usb_babyface *chip)
+{
+	int out, ret;
+
+	for (out = 0; out <= 1; out++) {
+		ret = bf_xpoint_write(chip, out, 1, chip->xpoint[out][1][0],
+				      chip->xpoint[out][1][1]);
+		if (ret < 0)
+			return ret;
+	}
+	return 0;
+}
+
+static int bf_ms_get(struct snd_kcontrol *kctl,
+		     struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
+
+	ucontrol->value.integer.value[0] = chip->ms_proc;
+	return 0;
+}
+
+/* MS-proc: engage per the cap_ms2.pcap ON pattern - 0x0000 in the
+ * four AN2 (side) crosspoints, AN1/2 0x0001/0x001B and PH3/4
+ * 0x0035/0x004F - the side path is muted (ear-verified 2026-08-26
+ * with the mic on AN2: MS ON = silence); release restores each
+ * block's cached fader values (host-side, like TotalMix).  The mute
+ * lives in bf_mono_cell(), so a fader write while engaged stays muted
+ * and the state restore replays it from the cache.
+ * (The 0x1000/0x0004 writes are the DISENGAGE restore values seen in
+ * cap_ms2 - the driver had them inverted on the engage path.)
+ */
+static int bf_ms_put(struct snd_kcontrol *kctl,
+		     struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
+	bool on = ucontrol->value.integer.value[0];
+	int ret;
+
+	guard(mutex)(&chip->mutex);
+	if (chip->shutdown)
+		return -ENODEV;
+	if (on == chip->ms_proc)
+		return 0;
+	/* The flag first: bf_xpoint_write() mutes AN2 in the AN1/2 and
+	 * PH3/4 blocks while it is set (bf_mono_cell), and writes each
+	 * block's cached level back, phase and trim included, when it is
+	 * cleared.  On a failed write the old state goes back, on the wire
+	 * too as far as it goes.
+	 */
+	chip->ms_proc = on;
+	ret = bf_ms_write(chip);
+	if (ret < 0) {
+		chip->ms_proc = !on;
+		bf_ms_write(chip);
+		return ret;
+	}
+	return 1;
+}
+
+/* DIM: 20 dB off the Phones master (out 1, both registers, see
+ * bf_dim_step()), plus the 0x17 wVal=0x2000 wIdx=0x2000 flag; release
+ * restores the pre-DIM master.  The master cache keeps the real volume.
+ * TotalMix dims whichever output its Main Out names; that setting lives
+ * on the host only (reassigning it writes nothing), and Phones is what
+ * it names on a Babyface Pro out of the box.
+ */
+static int bf_dim_get(struct snd_kcontrol *kctl,
+		      struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
+
+	ucontrol->value.integer.value[0] = chip->dim;
+	return 0;
+}
+
+/* Apply DIM on the wire.  chip->mutex must be held by the caller, the
+ * "Dim Switch" put.
+ */
+int bf_dim_apply(struct snd_usb_babyface *chip, bool on)
+{
+	bool old = chip->dim;
+	bool muted = chip->muted[1];
+	u16 step_l, step_r;
+	int ret;
+
+	lockdep_assert_held(&chip->mutex);
+	if (on) {
+		chip->dim_saved[0] = chip->master[1][0];
+		chip->dim_saved[1] = chip->master[1][1];
+	}
+	chip->dim = on;
+	step_l = on ? chip->master[1][0] : chip->dim_saved[0];
+	step_r = on ? chip->master[1][1] : chip->dim_saved[1];
+	ret = bf_vendor_write(chip, BF_REQ_GAIN,
+			      bf_out_reg8(muted, on, step_l),
+			      BF_REG_MASTER_8 + 2 * 1);
+	if (ret < 0)
+		goto out;
+	ret = bf_vendor_write(chip, BF_REQ_GAIN,
+			      bf_out_reg8(muted, on, step_r),
+			      BF_REG_MASTER_8 + 2 * 1 + 1);
+	if (ret < 0)
+		goto out;
+	ret = bf_vendor_write(chip, BF_REQ_CROSSPOINT,
+			      bf_out_reg16(muted, on, step_l),
+			      BF_REG_MASTER_16 + 2 * 1);
+	if (ret < 0)
+		goto out;
+	ret = bf_vendor_write(chip, BF_REQ_CROSSPOINT,
+			      bf_out_reg16(muted, on, step_r),
+			      BF_REG_MASTER_16 + 2 * 1 + 1);
+	if (ret < 0)
+		goto out;
+	ret = bf_vendor_write(chip, BF_REQ_PREAMP,
+			      on ? 0x2000 : 0x0000, 0x2000);
+	if (ret < 0)
+		goto out;
+	return 0;
+out:
+	chip->dim = old;
+	return ret;
+}
+
+static int bf_dim_put(struct snd_kcontrol *kctl,
+		      struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
+	bool on = ucontrol->value.integer.value[0];
+	int ret = 0;
+
+	guard(mutex)(&chip->mutex);
+	if (chip->shutdown)
+		return -ENODEV;
+	if (on == chip->dim)
+		return 0;
+	ret = bf_dim_apply(chip, on);
+	if (ret == 0)
+		ret = 1;
+	return ret;
+}
+
+/* Width of a stereo source (TotalMix FX's width knob, -1.00..+1.00 in
+ * hundredths): +1.00 is plain stereo, 0 is mono, -1.00 swaps the sides.
+ * It is a property of the source, so it applies to the source's
+ * crosspoints into every output; see bf_xpoint_write().
+ */
+static int bf_xwidth_info(struct snd_kcontrol *kctl,
+			  struct snd_ctl_elem_info *uinfo)
+{
+	uinfo->type = SNDRV_CTL_ELEM_TYPE_INTEGER;
+	uinfo->count = 1;
+	uinfo->value.integer.min = -BF_WIDTH_STEREO;
+	uinfo->value.integer.max = BF_WIDTH_STEREO;
+	uinfo->value.integer.step = 1;
+	return 0;
+}
+
+static int bf_xwidth_get(struct snd_kcontrol *kctl,
+			 struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
+
+	ucontrol->value.integer.value[0] = chip->xwidth[kctl->private_value];
+	return 0;
+}
+
+static int bf_xwidth_put(struct snd_kcontrol *kctl,
+			 struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
+	int src = kctl->private_value;
+	long w = ucontrol->value.integer.value[0];
+	int out, ret;
+	s8 old;
+
+	if (w < -BF_WIDTH_STEREO || w > BF_WIDTH_STEREO)
+		return -EINVAL;
+
+	guard(mutex)(&chip->mutex);
+	if (chip->shutdown)
+		return -ENODEV;
+	if (w == chip->xwidth[src])
+		return 0;
+	old = chip->xwidth[src];
+	chip->xwidth[src] = w;
+	for (out = 0; out < 6; out++) {
+		ret = bf_xpoint_write(chip, out, src, chip->xpoint[out][src][0],
+				      chip->xpoint[out][src][1]);
+		if (ret < 0) {
+			chip->xwidth[src] = old;
+			return ret;
+		}
+	}
+	return 1;
+}
+
+int babyface_create_xwidths(struct snd_usb_babyface *chip)
+{
+	struct snd_kcontrol *kctl;
+	int src, err;
+
+	for (src = BF_SRC_STEREO; src < 14; src++) {
+		kctl = snd_ctl_new1(&(struct snd_kcontrol_new){
+			.iface = SNDRV_CTL_ELEM_IFACE_MIXER,
+			.name = "Width",
+			.info = bf_xwidth_info,
+			.get = bf_xwidth_get,
+			.put = bf_xwidth_put,
+			.private_value = src,
+		}, chip);
+		if (!kctl)
+			return -ENOMEM;
+		/* "AS1/2 Width", "PB1 Width"... */
+		strscpy(kctl->id.name, bf_sources[src].name,
+			sizeof(kctl->id.name));
+		strlcat(kctl->id.name, " Width", sizeof(kctl->id.name));
+		err = snd_ctl_add(chip->card, kctl);
+		if (err < 0)
+			return err;
+	}
+	return 0;
+}
+
+static int bf_fx_send_info(struct snd_kcontrol *kctl,
+			   struct snd_ctl_elem_info *uinfo)
+{
+	uinfo->type = SNDRV_CTL_ELEM_TYPE_INTEGER;
+	uinfo->count = 1;
+	uinfo->value.integer.min = 0;
+	uinfo->value.integer.max = 0x1000;
+	uinfo->value.integer.step = 1;
+	return 0;
+}
+
+static int bf_fx_send_get(struct snd_kcontrol *kctl,
+			  struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
+
+	ucontrol->value.integer.value[0] = chip->fx_send;
+	return 0;
+}
+
+static int bf_fx_send_put(struct snd_kcontrol *kctl,
+			  struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
+	long nv = ucontrol->value.integer.value[0];
+	u16 v;
+	int ret = 0;
+
+	/* Check before narrowing (a value >= 0x10000 would wrap to a
+	 * passing u16); see bf_master_put().
+	 */
+	if (nv < 0 || nv > 0x1000)
+		return -EINVAL;
+	v = nv;
+
+	guard(mutex)(&chip->mutex);
+	if (chip->shutdown)
+		return -ENODEV;
+	if (v == chip->fx_send)
+		return 0;
+	ret = bf_vendor_write(chip, BF_REQ_CROSSPOINT, v, 0x0138);
+	if (ret < 0)
+		return ret;
+	ret = bf_vendor_write(chip, BF_REQ_CROSSPOINT, v, 0x0153);
+	if (ret < 0)
+		return ret;
+	chip->fx_send = v;
+	return 1;
+}
+
+int babyface_create_flags(struct snd_usb_babyface *chip)
+{
+	struct snd_kcontrol *kctl;
+	int i, err;
+
+	kctl = snd_ctl_new1(&(struct snd_kcontrol_new){
+		.iface = SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name = "Varispeed Pitch",
+		.info = bf_pitch_info,
+		.get = bf_pitch_get,
+		.put = bf_pitch_put,
+	}, chip);
+	if (!kctl)
+		return -ENOMEM;
+	err = snd_ctl_add(chip->card, kctl);
+	if (err < 0)
+		return err;
+
+	for (i = 0; i < 6; i++) {
+		kctl = snd_ctl_new1(&(struct snd_kcontrol_new){
+			.iface = SNDRV_CTL_ELEM_IFACE_MIXER,
+			.name = "Loopback Switch",
+			.index = i,
+			.info = snd_ctl_boolean_mono_info,
+			.get = bf_loopback_get,
+			.put = bf_loopback_put,
+			.private_value = i,
+		}, chip);
+		if (!kctl)
+			return -ENOMEM;
+		err = snd_ctl_add(chip->card, kctl);
+		if (err < 0)
+			return err;
+		chip->loopback_kctl[i] = kctl;
+	}
+
+	kctl = snd_ctl_new1(&(struct snd_kcontrol_new){
+		.iface = SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name = "AN 1>2 Switch",
+		.info = snd_ctl_boolean_mono_info,
+		.get = bf_an12_get,
+		.put = bf_an12_put,
+	}, chip);
+	if (!kctl)
+		return -ENOMEM;
+	err = snd_ctl_add(chip->card, kctl);
+	if (err < 0)
+		return err;
+
+	kctl = snd_ctl_new1(&(struct snd_kcontrol_new){
+		.iface = SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name = "Sample Clock Source",
+		.info = bf_clock_info,
+		.get = bf_clock_get,
+		.put = bf_clock_put,
+	}, chip);
+	if (!kctl)
+		return -ENOMEM;
+	err = snd_ctl_add(chip->card, kctl);
+	if (err < 0)
+		return err;
+
+	kctl = snd_ctl_new1(&(struct snd_kcontrol_new){
+		.iface = SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name = "Optical Out Format",
+		.info = bf_optical_info,
+		.get = bf_optical_get,
+		.put = bf_optical_put,
+	}, chip);
+	if (!kctl)
+		return -ENOMEM;
+	err = snd_ctl_add(chip->card, kctl);
+	if (err < 0)
+		return err;
+
+	kctl = snd_ctl_new1(&(struct snd_kcontrol_new){
+		.iface = SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name = "AN1/2 Link Switch",
+		.info = snd_ctl_boolean_mono_info,
+		.get = bf_link_get,
+		.put = bf_link_put,
+	}, chip);
+	if (!kctl)
+		return -ENOMEM;
+	err = snd_ctl_add(chip->card, kctl);
+	if (err < 0)
+		return err;
+
+	kctl = snd_ctl_new1(&(struct snd_kcontrol_new){
+		.iface = SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name = "MS Processor Switch",
+		.info = snd_ctl_boolean_mono_info,
+		.get = bf_ms_get,
+		.put = bf_ms_put,
+	}, chip);
+	if (!kctl)
+		return -ENOMEM;
+	err = snd_ctl_add(chip->card, kctl);
+	if (err < 0)
+		return err;
+
+	kctl = snd_ctl_new1(&(struct snd_kcontrol_new){
+		.iface = SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name = "Dim Switch",
+		.info = snd_ctl_boolean_mono_info,
+		.get = bf_dim_get,
+		.put = bf_dim_put,
+	}, chip);
+	if (!kctl)
+		return -ENOMEM;
+	err = snd_ctl_add(chip->card, kctl);
+	if (err < 0)
+		return err;
+
+	kctl = snd_ctl_new1(&(struct snd_kcontrol_new){
+		.iface = SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name = "FX Send Volume",
+		.info = bf_fx_send_info,
+		.get = bf_fx_send_get,
+		.put = bf_fx_send_put,
+	}, chip);
+	if (!kctl)
+		return -ENOMEM;
+	err = snd_ctl_add(chip->card, kctl);
+	if (err < 0)
+		return err;
+
+	return 0;
+}
diff --git a/sound/usb/babyfacepro/babyfacepro.c b/sound/usb/babyfacepro/babyfacepro.c
index d1c11517e..a7c33ebb4 100644
--- a/sound/usb/babyfacepro/babyfacepro.c
+++ b/sound/usb/babyfacepro/babyfacepro.c
@@ -100,14 +100,26 @@ int bf_vendor_read(struct snd_usb_babyface *chip, u8 req, u16 idx, u8 *buf)
 				    0, idx, buf, 4, BF_CTL_TIMEOUT, GFP_KERNEL);
 }
 
-/* Sends the BF_REG_KEEPALIVE_SETTINGS word (PROTOCOL.md: "keepalive
- * 0x10 0x05CF wVal = host settings-state register" - a single shared
- * word, not independent per-setting writes).  The clock source is
- * Internal.
+/* Composes and sends the BF_REG_KEEPALIVE_SETTINGS word from every
+ * currently-tracked flag together (PROTOCOL.md: "keepalive 0x10 0x05CF
+ * wVal = host settings-state register" - a single shared word, not
+ * independent per-setting writes).  Clock source and Optical Out format
+ * are tracked today; the single call site this replaces (which used to
+ * hardcode 0x0001, i.e. "always Internal") is why this exists as its own
+ * function rather than an inline write at each call site - the next
+ * flag added to this word (EQ for Record, this driver's own upstream
+ * follow-up list) just OR's in here too, instead of every caller needing
+ * to remember every other bit.
  */
 int bf_settings_write(struct snd_usb_babyface *chip)
 {
-	return bf_vendor_write(chip, BF_REQ_KEEPALIVE, BF_SETTINGS_CLOCK_INTERNAL,
+	u16 w = chip->clock_optical ? BF_SETTINGS_CLOCK_OPTICAL :
+				       BF_SETTINGS_CLOCK_INTERNAL;
+
+	if (chip->optical_spdif)
+		w |= BF_SETTINGS_OPTICAL_SPDIF;
+
+	return bf_vendor_write(chip, BF_REQ_KEEPALIVE, w,
 			       BF_REG_KEEPALIVE_SETTINGS);
 }
 
@@ -193,6 +205,7 @@ int bf_pitch_write(struct snd_usb_babyface *chip, int pitch)
 int bf_cold_init(struct snd_usb_babyface *chip)
 {
 	const struct bf_rate *r;
+	u16 w;
 	int ret, i;
 
 	for (i = 0; i <= 0x3d; i++) {
@@ -225,8 +238,12 @@ int bf_cold_init(struct snd_usb_babyface *chip)
 	r = bf_rate_lookup(chip->rate);
 	if (!r)
 		return -EINVAL;
-	ret = bf_vendor_write(chip, BF_REQ_KEEPALIVE,
-			      (bf_rate_family(r) << 4) | BF_SETTINGS_CLOCK_INTERNAL,
+	w = (bf_rate_family(r) << 4) |
+	    (chip->clock_optical ? BF_SETTINGS_CLOCK_OPTICAL :
+				   BF_SETTINGS_CLOCK_INTERNAL);
+	if (chip->optical_spdif)
+		w |= BF_SETTINGS_OPTICAL_SPDIF;
+	ret = bf_vendor_write(chip, BF_REQ_KEEPALIVE, w,
 			      BF_REG_KEEPALIVE_INIT);
 	if (ret < 0)
 		return ret;
@@ -300,6 +317,63 @@ int babyface_restore_state(struct snd_usb_babyface *chip)
 	return bf_pitch_write(chip, chip->pitch);
 }
 
+/* Re-apply the state that sits on top of the masters and crosspoints
+ * (the routing flags, DIM) after a state restore.  MS,
+ * Trim and phase invert ride on the crosspoints themselves.  The write
+ * patterns mirror the corresponding _put() handlers.  Caller holds
+ * chip->mutex.
+ */
+int bf_state_apply_flags(struct snd_usb_babyface *chip)
+{
+	int out, ret, on_out = -1;
+
+	/* Loopback: the full 30-channel map from the cached state (the
+	 * single-active invariant keeps at most one pair at 0x0001).
+	 */
+	for (out = 0; out < 6; out++) {
+		if (chip->loopback[out]) {
+			on_out = out;
+			break;
+		}
+	}
+	ret = bf_loopback_write_map(chip, on_out, on_out >= 0);
+	if (ret < 0)
+		return ret;
+
+	ret = bf_vendor_write(chip, BF_REQ_PREAMP,
+			      (chip->linked ? 0x0400 : 0x0000) |
+			      (chip->an12 ? 0x1000 : 0x0000), 0x1000);
+	if (ret < 0)
+		return ret;
+	ret = bf_preamp_commit(chip);
+	if (ret < 0)
+		return ret;
+
+	ret = bf_vendor_write(chip, BF_REQ_CROSSPOINT, chip->fx_send, 0x0138);
+	if (ret < 0)
+		return ret;
+	ret = bf_vendor_write(chip, BF_REQ_CROSSPOINT, chip->fx_send, 0x0153);
+	if (ret < 0)
+		return ret;
+
+	/* An engaged MS processor, Trim and phase invert come back with
+	 * babyface_restore_state()'s crosspoint loop (bf_mono_cell), and at
+	 * probe all three are off: nothing is written behind the cache.
+	 */
+
+	/* Re-apply an engaged DIM.  bf_dim_apply() rebuilds dim_saved
+	 * from the Phones master, which is still zero on a fresh chip,
+	 * and keeps the mute state on top of the -20 dB step.
+	 */
+	if (chip->dim) {
+		ret = bf_dim_apply(chip, true);
+		if (ret < 0)
+			return ret;
+	}
+
+	return 0;
+}
+
 static bool babyface_capture_copy(struct snd_usb_babyface *chip,
 				  struct snd_pcm_substream *subs,
 				  const u8 *data, unsigned int frames)
@@ -1636,6 +1710,13 @@ static int babyface_probe(struct usb_interface *intf,
 		dev_err(&intf->dev, "default mixer restore failed: %d\n", err);
 		goto error;
 	}
+	/* The cold init cleared the flag registers as well. */
+	scoped_guard(mutex, &chip->mutex)
+		err = bf_state_apply_flags(chip);
+	if (err < 0) {
+		dev_err(&intf->dev, "flag restore failed: %d\n", err);
+		goto error;
+	}
 	/* Keep the allocation size independent of the active USB mode. */
 	urbsize = BF_WORDS_PER_FRAME * sizeof(u32) * chip->frames_per_urb;
 	chip->urbs_in = kcalloc(chip->nurbs, sizeof(*chip->urbs_in), GFP_KERNEL);
@@ -1697,6 +1778,12 @@ static int babyface_probe(struct usb_interface *intf,
 		goto error;
 	}
 
+	err = babyface_create_xwidths(chip);
+	if (err < 0) {
+		dev_err(&intf->dev, "width creation failed: %d\n", err);
+		goto error;
+	}
+
 	err = babyface_create_trim(chip);
 	if (err < 0) {
 		dev_err(&intf->dev, "phase/split/trim control creation failed: %d\n", err);
@@ -1709,6 +1796,12 @@ static int babyface_probe(struct usb_interface *intf,
 		goto error;
 	}
 
+	err = babyface_create_flags(chip);
+	if (err < 0) {
+		dev_err(&intf->dev, "flag control creation failed: %d\n", err);
+		goto error;
+	}
+
 	err = snd_card_register(chip->card);
 	if (err < 0) {
 		dev_err(&intf->dev, "snd_card_register failed: %d\n", err);
diff --git a/sound/usb/babyfacepro/babyfacepro.h b/sound/usb/babyfacepro/babyfacepro.h
index be3b19a12..18bc7f005 100644
--- a/sound/usb/babyfacepro/babyfacepro.h
+++ b/sound/usb/babyfacepro/babyfacepro.h
@@ -115,9 +115,17 @@
 
 /* Host settings-state word carried by the BF_REG_KEEPALIVE_SETTINGS
  * keepalive (PROTOCOL.md "keepalive 0x10 0x05CF wVal = host settings-
- * state register", hardware-verified 2026-08-22/23).
+ * state register", hardware-verified 2026-08-22/23): clock source is
+ * NOT a register write at all, only this flag word changes.  Bit 2 =
+ * clock Optical (bit clear = Internal, the default); bit 10 = Optical-Out
+ * S/PDIF (bit clear = ADAT, the default).  Bit 6 (EQ for Record) is next
+ * in the driver's own upstream follow-up list, not wired to a control
+ * yet - the composer below OR's in every tracked bit, structured so that
+ * one can be added the same way without another flag-stomping rewrite.
  */
 #define BF_SETTINGS_CLOCK_INTERNAL	0x0001
+#define BF_SETTINGS_CLOCK_OPTICAL	0x0004
+#define BF_SETTINGS_OPTICAL_SPDIF	0x0400
 
 /* Preamp state byte (0x17, wIdx 0x003F - full state, verified).  This
  * is the write index; the state reads back at BF_REG_PREAMP_READ (a read
@@ -186,6 +194,15 @@
 #define BF_REG_XPOINT_BASE_R		0x001a	/* + 0x34*pair + idx_r */
 #define BF_REG_XPOINT_STRIDE		0x0034
 
+#define BF_REQ_LOOPBACK			0x15	/* per-output-channel flag */
+
+/* Loopback map width (captured 2026-08-25, cap_loopback2.pcap):
+ * TotalMix writes the FULL 30-channel 0x15 map on every toggle (ON =
+ * the pair at 0x0001 + the other 28 at 0x0000; OFF = all 0x0000).
+ * wIdx = 2xout_index: AN1/2 = 0/1, PH3/4 = 2/3, AS1/2 = 4/5, ...
+ */
+#define BF_LOOPBACK_CHANNELS		30
+
 /* The "cross" register block within each output: the L-registers sit at
  * odd offsets 5..23 and the R-registers at even offsets 4..22 (the stereo
  * source pairs that can be cross-linked).  bf_crosspoint_clear_cross()
@@ -347,6 +364,17 @@ struct snd_usb_babyface {
 					 * (0 = +4dBu, the default)
 					 */
 	struct snd_kcontrol *trim_kctl[4]; /* for snd_ctl_notify */
+	bool loopback[6];
+	struct snd_kcontrol *loopback_kctl[6]; /* for snd_ctl_notify */
+	bool an12;			/* AN 1>2 copy */
+	bool linked;			/* AN1/2 input link */
+	bool ms_proc;			/* MS processor engaged */
+	bool clock_optical;		/* clock source: false = Internal (default) */
+	bool optical_spdif;		/* Optical Out: false = ADAT (default) */
+	s8 xwidth[14];			/* stereo sources' width, -100..100 */
+	u16 fx_send;			/* FX send level 0..0x1000 */
+	u16 dim_saved[2];		/* pre-DIM Phones master (out 1 L/R) */
+	bool dim;			/* DIM engaged (-20 dB on Phones) */
 };
 
 struct bf_rate {
@@ -375,6 +403,7 @@ extern const struct snd_pcm_hw_constraint_list bf_rates_constraint;
 
 /* Mixer-state persistence across interface re-probes. */
 int babyface_restore_state(struct snd_usb_babyface *chip);
+int bf_state_apply_flags(struct snd_usb_babyface *chip);
 
 /* babyfacepro-ctl.c */
 int bf_crosspoint_clear_cross(struct snd_usb_babyface *chip,
@@ -385,13 +414,18 @@ int bf_xpoint_write(struct snd_usb_babyface *chip, int out, int src,
 		    u16 l, u16 r);
 int babyface_create_masters(struct snd_usb_babyface *chip);
 int babyface_create_xpoints(struct snd_usb_babyface *chip);
+int babyface_create_xwidths(struct snd_usb_babyface *chip);
 int babyface_create_trim(struct snd_usb_babyface *chip);
 int babyface_create_preamp(struct snd_usb_babyface *chip);
 int bf_preamp_state_write(struct snd_usb_babyface *chip);
+int bf_preamp_commit(struct snd_usb_babyface *chip);
 int bf_phase_apply(struct snd_usb_babyface *chip, int mic, bool invert);
 int bf_trim_apply(struct snd_usb_babyface *chip, int mic);
 int bf_gain_max_db(int mic);
 u8 bf_gain_raw(int mic, int db);
+int bf_loopback_write_map(struct snd_usb_babyface *chip, int out, bool on);
+int bf_dim_apply(struct snd_usb_babyface *chip, bool on);
+int babyface_create_flags(struct snd_usb_babyface *chip);
 
 /* Master gain-law helpers (babyfacepro-ctl.c). */
 int bf_master_16bit(int half_db);	/* dBx2 -> 16-bit master */
-- 
2.56.1

