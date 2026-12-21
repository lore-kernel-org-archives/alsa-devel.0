Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D08606EB21
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=naDIIs6s
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 198C360BAC;
	Mon, 21 Dec 2026 19:12:41 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 198C360BAC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797876771;
	bh=YlcXIA9XVhiaOivFj1YJjJfNH0dQwtAIWoOgHog7zYI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=naDIIs6sM7/mLWB8/DZm+aQwcy5FxdvXBdWnBtZ9YyNldGIJPfTs9ufyogZKYw6Vb
	 qhFangNjluZKQ3nN2RufqIzl2KRqFsaSLbyzw+8JeQt3FAGTmJKGGIxDcq3Kk/fNed
	 Yva+zRn9P0a72+AbU3KZDMb+LKNujtxXEgGXAOqA=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1CA92F80617; Mon, 21 Dec 2026 18:53:49 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id C55FBF89EF7;
	Mon, 21 Dec 2026 18:53:49 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2CE14F8053D; Mon, 21 Dec 2026 16:31:52 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797867104;
	b=TqPol9tWbRbkcLglmgEqX6hSHC2+gcnWFanxE4TPc2Em9c7kviRX1V2eMJeVGI4isWXI
	 4da8yYuGtmciaCtme46QlezNUxlnyunn2DHLiIDcLTw2GMRUofO91Mc7CxvxzGIy+2q7t
	 HLvmmVxX5M3Mg4+zboIWjmCxQwf/zx8PjcvnYluqiTyy5Q9Znvg6/8ygcerXOLaM7XS26
	 ECFQu62NSIFHkENLmc9HMjqITrcf7o1SbgwRXYJcicthIl4xgB6CpmX3fpQKjQVxZA6oM
	 fGHTvmRm1eeOks5uVPYxONOQyAQ/r3WBtZD5IQ4Qd7CbxZDfFtkP4VW4wKf/fBxhtpA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797867104;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=YlcXIA9XVhiaOivFj1YJjJfNH0dQwtAIWoOgHog7zYI=;
	b=IdmwNPSUbybKcz8BDTJ4TJp4vvt7Q8aegrbbhi9Hj//3kk6b+HTwtXV0d5e1R2S388L0
	 4ydXWBrVU0n+H989zuMsrzQjCqsi5ivHsIbvbS+djst9O5+4Pz9wqIsHB2JFNZeTBUPLr
	 zJLUSgWaGARKbNK+oy9UPx3VirFIoDhDZ/fTI+SDyHYM9U3fV/qmZcWdq9alKTGKI9FnW
	 KDD5YlfAPgVQGB78aSP0Q+MmGKcw+cIHUptseapDPk2SkmNWrHvRsENzUgo7o1p07y6TI
	 qGpdH7kEI361fgCnirnwnvcz/WyTXnWR3cEWeT7oxJizNm6vcBJmxiR/FMZJwEb/O8Q==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id D36BEF80557
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 16:31:43 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz D36BEF80557
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so2327625e9.1
        for <alsa-devel@alsa-project.org>;
 Mon, 21 Dec 2026 07:31:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797867103; x=1798471903;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=97EWIKsoAeov5b+gXOhckyg29nXywJEpz1fyKROjj6c=;
        b=isF5j6tIWD+z2+4eS8f5MOOMC/nGG1hcZXf5vfCJ/Zl92Gcd+3+TuoHHpGu+1YPM/j
         EgwKI+LUcbYleQDqmGFYcCYIY1wFlXVQWmz2SdWa1hEFGVVDAnNabPK8mNsGsFAPv2G6
         DeUnrfiWJ8R4LcGquG32NNmQ6+xrAb5rCeEieih/U8tgPC1IUvclFkM316Pk6bt4fXmI
         jkaYb4jRW3Mr45LznzcBdLb+4o5gZG/vm1wCrNDTnDVHCQ/gt8eBnTvC3wGozoO3xiTf
         aN7my0o/0X5SKEz8uSyyiZAz8Ij/+saop66gPifkguG/upozNcWw5pJDb8P9wWPuyfXK
         Tqcg==
X-Forwarded-Encrypted: i=1;
 AL+hErEsXp74WAJvip9iGGVnO+MjPdZHg7T2Bp9GlgnRgi6tOKJDBk4o/y5iNwuGSMmL4ACARK9nD/i/tNzM@alsa-project.org
X-Gm-Message-State: AB4q+uFH/L9Bw2o8NtmtkFobz8JFfbhI1RdB+NoRsSTxjgBRA9iqJ9zL
	0ttD9Qhvou3V2dt5CdnjJOyWzB7tmY15IUOFJs5NdI1TARfQqhif+GLD
X-Gm-Gg: AZFdTZdWBRdPyNXXAc6ZClQTGWlgkAs2gZooDsdnBVpmEXp9CaHVE7xOz7DcCmG1EDL
	ySNXUHRUu9/rXcg8pftpMEdjIssge4fF99aTiUrNXrW2Fuzu7Il7s1pNmJBfsRyIAIbrHKVOJdD
	60n4ZyHZkOr4HyqtiZJotD9qDEIj/OllT91K8Sryupv0FqUIKktBOYiePCigGqjZYemo/ETF5E5
	pTo1VQXBPEEKwoSijkg4CC4+xvJZX7Sy5aIO+JVGHf52Hz40FoybTx7dnq7yUTgcdO6ktntd9ll
	wgFin7aKRsjVXPjQddpn/o7+2NVSEW9aeTAcdwdCxG6rXCFhX8Oe6K6iV3JdT9lldZLHU7rcSXY
	eiLnXpo8aZpa7R3N8KKl42R8f8ii2BgfYxZOltYxI/98x/hJMnRQmPAuAKM+K5Ks65RxPpbJgv0
	8XOz0OLFKuHA021IZlex6kBCViriM6Ml3SK2zIzx2cFNIRxvWV0KQSBmxLUCYcepd0/JN4pug+N
	3fSGsyrSHdfRSKRqMMbY43zYkRLevoGflh5MkX6h9AaiZsMBWApYnXqZgVf6MZhYcvwXaQ+/AZ3
	J4m5US3hl2i+ZxmZiMI6rbSwXRV/1YilYZ5LEfePl3rKbzHp1GmTwPhQGQufgwnzDXg22P0tY2H
	dGEt4P9PBsDP15sdePudr1+1zAWM4r0K5hH2m7xuKK5Wpigw8TDtRghtHnasRFbZibX3GQ1fD3Z
	hpRdNDJHqk/zAQXRD+iZrl4A==
X-Received: by 2002:a05:600c:4f81:b0:4bd:84ee:f6d4 with SMTP id
 5b1f17b1804b1-4bdcce3a308mr7105985e9.16.1797867102686;
        Mon, 21 Dec 2026 07:31:42 -0800 (PST)
Received: from cachyos.tail5c16e2.ts.net
 (2a01cb0c82caf900a186612f304bfea5.ipv6.abo.wanadoo.fr.
 [2a01:cb0c:82ca:f900:a186:612f:304b:fea5])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5598671sm175912415e9.9.2026.12.21.07.31.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:31:42 -0800 (PST)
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
Subject: [PATCH v10 4/8] ALSA: usb: babyfacepro: add routing flags and
 varispeed pitch
Date: Mon, 21 Dec 2026 16:31:32 +0100
Message-ID: <20261221153136.355620-5-ismail@ismailbahloul.com>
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
Message-ID-Hash: KU3KNMMF4M3KXOY2NP6FKGWD3TWEFYRS
X-Message-ID-Hash: KU3KNMMF4M3KXOY2NP6FKGWD3TWEFYRS
X-Mailman-Approved-At: Mon, 21 Dec 2026 17:53:05 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/KU3KNMMF4M3KXOY2NP6FKGWD3TWEFYRS/>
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
 sound/usb/babyfacepro/babyfacepro-ctl.c | 933 ++++++++++++++++++++++--
 sound/usb/babyfacepro/babyfacepro.c     | 107 ++-
 sound/usb/babyfacepro/babyfacepro.h     |  36 +-
 3 files changed, 999 insertions(+), 77 deletions(-)

diff --git a/sound/usb/babyfacepro/babyfacepro-ctl.c b/sound/usb/babyfacepro/babyfacepro-ctl.c
index 4809c31ce..d3151cbd5 100644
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
@@ -180,8 +182,13 @@ int babyface_write_default_mixer(struct snd_usb_babyface *chip)
 	 * and the hardware inputs off.  The addresses use the source's
 	 * idx_l/idx_r on the pair's block - writing the raw index on both
 	 * bases would put PB1 R on the L side and PB1 L on the R side (L+R
-	 * on both = mono).
+	 * on both = mono).  The "cross" registers (L-reg idx_r / R-reg
+	 * idx_l), which the 0x16 cold-init clear (0x00-0x3D) leaves as the
+	 * last session set them, are written too: a stereo source writes
+	 * all four of its cells, the cross ones 0 at full stereo width.
 	 */
+	for (src = 0; src < 14; src++)
+		chip->xwidth[src] = BF_WIDTH_STEREO;
 	for (out = 0; out < 6; out++) {
 		for (src = 0; src < 14; src++) {
 			/* Only the playback channels are routed out of the
@@ -203,58 +210,18 @@ int babyface_write_default_mixer(struct snd_usb_babyface *chip)
 			chip->xpoint[out][src][1] = level;
 		}
 
-	/* Host settings word (clock source Internal). */
+	/* Host settings word - composed from tracked state (clock defaults
+	 * to Internal, chip->clock_optical is zero-initialized).
+	 */
 	return bf_settings_write(chip);
 }
 
-/* The four master registers of one output, in TotalMix's order: the
- * 8-bit is the analog level, the 16-bit the digital one.
- */
-static int bf_master_write(struct snd_usb_babyface *chip, int out,
-			   bool muted, u16 l, u16 r)
-{
-	int ret;
-
-	ret = bf_vendor_write(chip, BF_REQ_GAIN,
-			      muted ? BF_MASTER_MUTE : bf_master_reg8(l),
-			      BF_REG_MASTER_8 + 2 * out);
-	if (ret < 0)
-		return ret;
-	ret = bf_vendor_write(chip, BF_REQ_GAIN,
-			      muted ? BF_MASTER_MUTE : bf_master_reg8(r),
-			      BF_REG_MASTER_8 + 2 * out + 1);
-	if (ret < 0)
-		return ret;
-	ret = bf_vendor_write(chip, BF_REQ_CROSSPOINT,
-			      muted ? 0 : bf_master_reg16(l),
-			      BF_REG_MASTER_16 + 2 * out);
-	if (ret < 0)
-		return ret;
-	return bf_vendor_write(chip, BF_REQ_CROSSPOINT,
-			       muted ? 0 : bf_master_reg16(r),
-			       BF_REG_MASTER_16 + 2 * out + 1);
-}
-
 /* The cold init's 0x16 clear leaves the 8-bit masters muted: the
  * output stays silent until a master write lands (hardware-verified
  * 2026-08-24 - only a write un-mutes the 8-bit register).  Re-apply
  * the six output masters + mutes from the cache; used by the state
  * restore that follows the cold init.
  */
-int bf_apply_masters(struct snd_usb_babyface *chip)
-{
-	int out, ret;
-
-	for (out = 0; out < 6; out++) {
-		ret = bf_master_write(chip, out, chip->muted[out],
-				      chip->master[out][0],
-				      chip->master[out][1]);
-		if (ret < 0)
-			return ret;
-	}
-	return 0;
-}
-
 /* dB TLV for the output masters: 0.5 dB per step, step 0 = mute,
  * step 1 = -90 dB, 181 = 0 dB, and the top step 193 = +6 dB, above
  * unity as on the OUT wheel (BF_MASTER_STEP_*).  WirePlumber needs it
@@ -286,6 +253,82 @@ static int bf_master_get(struct snd_kcontrol *kctl,
 	return 0;
 }
 
+/* DIM takes 20 dB off the current level, as TotalMix does: with the
+ * Phones master at -10 dB it writes the -30 dB pair (0xb7 / 0x0103),
+ * at -21.8 dB the -41.8 dB pair.  It never mutes: a level within 20 dB
+ * of the bottom goes to the bottom step.  Step 0 is the fader's own
+ * mute and stays muted.
+ */
+static u16 bf_dim_step(u16 step)
+{
+	if (!step)
+		return 0;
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
+/* The four master registers of one output, in TotalMix's order: the
+ * 8-bit is the analog level, the 16-bit the digital one.
+ */
+static int bf_master_write(struct snd_usb_babyface *chip, int out,
+			   bool muted, bool dim, u16 l, u16 r)
+{
+	int ret;
+
+	ret = bf_vendor_write(chip, BF_REQ_GAIN, bf_out_reg8(muted, dim, l),
+			      BF_REG_MASTER_8 + 2 * out);
+	if (ret < 0)
+		return ret;
+	ret = bf_vendor_write(chip, BF_REQ_GAIN, bf_out_reg8(muted, dim, r),
+			      BF_REG_MASTER_8 + 2 * out + 1);
+	if (ret < 0)
+		return ret;
+	ret = bf_vendor_write(chip, BF_REQ_CROSSPOINT,
+			      bf_out_reg16(muted, dim, l),
+			      BF_REG_MASTER_16 + 2 * out);
+	if (ret < 0)
+		return ret;
+	return bf_vendor_write(chip, BF_REQ_CROSSPOINT,
+			       bf_out_reg16(muted, dim, r),
+			       BF_REG_MASTER_16 + 2 * out + 1);
+}
+
+/* Replay the masters from the cache.  DIM is applied here already, so
+ * that the Phones never play 20 dB too loud while the rest of a resume
+ * is written.
+ */
+int bf_apply_masters(struct snd_usb_babyface *chip)
+{
+	int out, ret;
+
+	for (out = 0; out < 6; out++) {
+		ret = bf_master_write(chip, out, chip->muted[out],
+				      out == 1 && chip->dim,
+				      chip->master[out][0],
+				      chip->master[out][1]);
+		if (ret < 0)
+			return ret;
+	}
+	return 0;
+}
+
 static int bf_master_put(struct snd_kcontrol *kctl,
 			 struct snd_ctl_elem_value *ucontrol)
 {
@@ -293,6 +336,7 @@ static int bf_master_put(struct snd_kcontrol *kctl,
 	int out = bf_master_out[kctl->private_value];
 	long nl = ucontrol->value.integer.value[0];
 	long nr = ucontrol->value.integer.value[1];
+	bool muted, dim;
 	u16 l, r;
 	int ret = 0;
 
@@ -313,18 +357,26 @@ static int bf_master_put(struct snd_kcontrol *kctl,
 	if (l == chip->master[out][0] && r == chip->master[out][1])
 		return 0;
 
-	ret = bf_master_write(chip, out, chip->muted[out], l, r);
+	muted = chip->muted[out];
+	dim = out == 1 && chip->dim;
+
+	ret = bf_master_write(chip, out, muted, dim, l, r);
 	if (ret < 0) {
 		/* Some registers may hold the new level: put the cached one
 		 * back, or writing it again would be taken as no change.
 		 */
-		bf_master_write(chip, out, chip->muted[out],
-				chip->master[out][0], chip->master[out][1]);
+		bf_master_write(chip, out, muted, dim, chip->master[out][0],
+				chip->master[out][1]);
 		return ret;
 	}
 
 	chip->master[out][0] = l;
 	chip->master[out][1] = r;
+	/* A Phones change while DIM is engaged re-bases the restore point. */
+	if (chip->dim && out == 1) {
+		chip->dim_saved[0] = l;
+		chip->dim_saved[1] = r;
+	}
 	return 1;
 }
 
@@ -347,6 +399,7 @@ static int bf_mute_put(struct snd_kcontrol *kctl,
 	struct snd_usb_babyface *chip = snd_kcontrol_chip(kctl);
 	int out = bf_master_out[kctl->private_value];
 	bool muted = !ucontrol->value.integer.value[0];
+	bool dim;
 	int ret = 0;
 
 	guard(mutex)(&chip->mutex);
@@ -355,13 +408,15 @@ static int bf_mute_put(struct snd_kcontrol *kctl,
 	if (muted == chip->muted[out])
 		return 0;
 
+	dim = out == 1 && chip->dim;
+
 	/* TotalMix keeps the pre-mute fader value host-side, so unmute
 	 * restores it; mute is the 8-bit mute code and a zero 16-bit.
 	 */
-	ret = bf_master_write(chip, out, muted, chip->master[out][0],
+	ret = bf_master_write(chip, out, muted, dim, chip->master[out][0],
 			      chip->master[out][1]);
 	if (ret < 0) {
-		bf_master_write(chip, out, !muted, chip->master[out][0],
+		bf_master_write(chip, out, !muted, dim, chip->master[out][0],
 				chip->master[out][1]);
 		return ret;
 	}
@@ -382,8 +437,17 @@ static u16 bf_xpoint_top(int src)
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
@@ -391,7 +455,7 @@ static u16 bf_xpoint_top(int src)
  *    cell staying zero (cap_ms2 writes 0x0000, not 0xffff).
  * The cache (chip->xpoint) keeps the mixer's own level either way.
  * Every write of a mono input's cell goes through here (the crosspoint
- * write, the panel wheel), so faders, Trim, phase and the state
+ * write, the panel wheel), so faders, Trim, MS, phase and the state
  * restore all agree, and nothing is written behind the cache.
  *
  * The cells are linear (0x16a0 = 0 dB), so the trim is the master
@@ -406,7 +470,9 @@ static u16 bf_mono_cell(struct snd_usb_babyface *chip, int out, int src,
 
 	if (src >= BF_SRC_STEREO)
 		return level;
-	if (chip->trim[src]) {
+	if (chip->ms_proc && src == 1 && out <= 1) {
+		v = 0;
+	} else if (chip->trim[src]) {
 		v = (v * bf_master_16bit(chip->trim[src] * 2) +
 		     BF_MASTER_0DB / 2) / BF_MASTER_0DB;
 		v = min_t(u32, v, BF_FADER_TOP);
@@ -438,15 +504,38 @@ int bf_xpoint_write(struct snd_usb_babyface *chip, int out, int src,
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
 
@@ -607,20 +696,15 @@ int babyface_create_masters(struct snd_usb_babyface *chip)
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
 
@@ -630,6 +714,16 @@ int bf_preamp_state_write(struct snd_usb_babyface *chip)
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
@@ -1153,3 +1247,704 @@ int babyface_create_preamp(struct snd_usb_babyface *chip)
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
+	guard(mutex)(&chip->mutex);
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
+	guard(mutex)(&chip->mutex);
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
+	guard(mutex)(&chip->mutex);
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
+	guard(mutex)(&chip->mutex);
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
+	guard(mutex)(&chip->mutex);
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
+	guard(mutex)(&chip->mutex);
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
+	guard(mutex)(&chip->mutex);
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
+	guard(mutex)(&chip->mutex);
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
+	guard(mutex)(&chip->mutex);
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
+	guard(mutex)(&chip->mutex);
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
index f27860fae..e474e56b3 100644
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
@@ -297,6 +314,63 @@ int babyface_restore_state(struct snd_usb_babyface *chip)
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
@@ -1644,6 +1718,13 @@ static int babyface_probe(struct usb_interface *intf,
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
@@ -1705,6 +1786,12 @@ static int babyface_probe(struct usb_interface *intf,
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
@@ -1717,6 +1804,12 @@ static int babyface_probe(struct usb_interface *intf,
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
index 3dd4c12a0..ab9ea2352 100644
--- a/sound/usb/babyfacepro/babyfacepro.h
+++ b/sound/usb/babyfacepro/babyfacepro.h
@@ -120,9 +120,17 @@
 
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
@@ -191,6 +199,15 @@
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
 /* Calibrated master value: 0 dB = 0x2000 (+6 dB = 0x4000).  See
  * CALIBRATION.md.  The crosspoint fader curve is DIFFERENT (0 dB =
  * 0x16a0, top 0x2d41 - see below).
@@ -333,6 +350,17 @@ struct snd_usb_babyface {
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
@@ -361,6 +389,7 @@ extern const struct snd_pcm_hw_constraint_list bf_rates_constraint;
 
 /* Mixer-state persistence across interface re-probes. */
 int babyface_restore_state(struct snd_usb_babyface *chip);
+int bf_state_apply_flags(struct snd_usb_babyface *chip);
 
 /* babyfacepro-ctl.c */
 int babyface_write_default_mixer(struct snd_usb_babyface *chip);
@@ -369,12 +398,17 @@ int bf_xpoint_write(struct snd_usb_babyface *chip, int out, int src,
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
 
 #endif /* __BABYFACEPRO_H */
-- 
2.56.1

