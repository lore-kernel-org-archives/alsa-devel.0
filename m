Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD7F606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:43:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=KjYLnGc6;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ef9hszz2
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 1E03060259;
	Wed, 30 Dec 2026 17:42:54 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 1E03060259
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648979;
	bh=2jpvBYPmWlarlnyqbewEbmg0+DfpUxpBhn/LQmOrmjg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=KjYLnGc6vVRxYa9k/TwqvpnmJlrrG7AM27aJkwB1vlb+TCYfMdrzMOCgR2+EMWniB
	 lQWcJXatnRUaYYcLyKnRo8mIczQ1IaBatjBTeCkblX3jdwMbDbnCuvva6PZKCKticH
	 bTB9KCR/vFaVsJjDfRV4R566edgcM59S/AVxCC+A=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 04F5BF89971; Wed, 30 Dec 2026 17:33:29 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 68C75F89963;
	Wed, 30 Dec 2026 17:33:29 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A3457F80571; Wed, 30 Dec 2026 10:12:34 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798621954;
	b=nBiGrNX6bsRKGKJufAFdAT9+UzJgwdDko4uaABEHtejUBuRKO0qQy3lfBJnLcuyF2ySL
	 j1QXBlT8NASD//g0fyoOreesOfEYSKlzlaU1Prk4lIxcOuFSAIxArfw6g/KYqK1foej3g
	 TQihlFe4081hz57Ssv4Y8t+bdZkwFVlyBcLqnrz1MuGGnVVUZB/h5iTXFX5YGHxhyMUDc
	 a3Qb5xXSwCJF1p3SnkVrzwEY/GXlsnJyB74C/zXx9ziE+/NJ2Ed451NryjjHRO4WpBbRG
	 iA7wdPHrkdKuiBhMumxaF9NQ56Ei33slYwqO4Hrua0G0Q0z6JJr6CKEE/7iILSsajQw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798621954;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=2jpvBYPmWlarlnyqbewEbmg0+DfpUxpBhn/LQmOrmjg=;
	b=BzUWAffMG2eJayT5IbH2ALoOSo//FbsBdYHTtKoqctLK+EzS2Ckfi5HjIXjLGHD568ty
	 S6FY7OWHP8N4O8fmT6enDt5Rf2OshbLNThkTrgBtH1yWxsb8IyYT3In41O5AbJNsZYnhI
	 DC+W1FC05Q8uDH/nDGOTM0riSssPZTVLNbtcZeP/1vynGnw5XBvgiCjE2RyjAQyy/x88J
	 8lzJv1MnCNXuhg+oi4vhsryCp6+uskZqaDsCHpl97QvRol3WyIbEY0pGQAwWAWNpz7qrO
	 Ad4Q3XvpnJEUcQ54ALladegQjDIPMBqBzFMZby4A61xdnU1af6oVyIvsxDbC/tZlCLw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=Ef9hszz2;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 03E86F80524
	for <alsa-devel@alsa-project.org>; Wed, 30 Dec 2026 10:12:31 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 03E86F80524
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=Ef9hszz2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=q7qNykd+/4aaj3Y7NqNMuQze3xJo5uKU6oPBMCaqpR4=;
	b=Ef9hszz2+cwRS9q4k5vWzK7ZR1bz6csur+sWu0Va9LJNATZFLzF61rOKXvEoqF
	o//oQWtgjyO9tAGJMmcZcEuK+eHpal3XorFPAZB2XdwyZJuwzadlF1PPZYCmo22m
	eyQizi4naLcspVR9fjyBQ7w5dr0wnoWkzzZuR43g68sV8=
Received: from NUCI9.lan (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAX6nL6yjRrJ7pjOw--.50323S3;
	Wed, 30 Dec 2026 17:12:28 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, pierre-louis.bossart@linux.dev,
 srini@kernel.org, david.rhodes@cirrus.com, rf@opensource.cirrus.com,
 lgirdwood@gmail.com, broonie@kernel.org, perex@perex.cz, tiwai@suse.com,
 i@seaslug.moe, j@metarealtyinc.ca, gregkh@linuxfoundation.org,
 arpith99@gmail.com, hverkuil+cisco@kernel.org, sakari.ailus@linux.intel.com,
 linux-arm-msm@vger.kernel.org, alsa-devel@alsa-project.org,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH v7 1/1] ASoC: qcom: q6asm: allow 96 kHz capture
Date: Wed, 30 Dec 2026 17:12:27 +0800
Message-ID: <179862194748.9920.9413415512010981184@163.com>
In-Reply-To: <179862194654.9920.5140754385607753267@163.com>
References: <179862194654.9920.5140754385607753267@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PygvCgAX6nL6yjRrJ7pjOw--.50323S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxWw4UKF43Xw17tFyUWr43GFg_yoW5Xw43pa
	y0krsrur95Jr4fXrnru3W0qF4fAayxJF9xKrZFy3yIyrn5JF95Xr47A3WqgF45Kr9rGFy8
	Xw4qv34S9FsxA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07joOJ5UUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xzZ3Ws0yvyJWgAA3J
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: HMXODTD6244ZM36ZEZMZZKCBONJS2OTW
X-Message-ID-Hash: HMXODTD6244ZM36ZEZMZZKCBONJS2OTW
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:32:18 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/HMXODTD6244ZM36ZEZMZZKCBONJS2OTW/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

The q6asm capture snd_pcm_hardware and Q6ASM_FEDAI_DRIVER capture DAI
advertise only rates up to 48 kHz, while the lpass-tx-macro already
supports 96 kHz and the WCD938X TX rate mask includes 96 kHz. This
prevents PipeWire/WirePlumber from using the default 96 kHz/24-bit
capture target.

Raise the capture snd_pcm_hardware rates/rate_max and the capture DAI
rates/rate_max to 96 kHz. The resulting capture rate set adds 12 kHz,
24 kHz, 88.2 kHz and 96 kHz to the existing 8-48 kHz rates; 64 kHz is
not exposed because the Q6ASM playback/compress capabilities do not
support it. The 96 kHz ceiling is kept in both rate_max fields.

The 4096-byte capture period cap is unchanged. It still allows 10 ms
periods for 96 kHz stereo S16_LE capture; 96 kHz stereo S24_3LE is limited
to 5 ms periods. Raising CAPTURE_MAX_PERIOD_SIZE would change capture
buffer sizing for all rates and is left as a separate change.

Tested on the Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC) with Linux
7.3.11 and the corresponding board support: 96 kHz stereo S16_LE capture
was recorded to a 384044-byte WAV file. The capture rate mask change was
compile-tested in the Y700 7.3.11 tree; runtime validation of this exact
mask is pending a reboot.

Signed-off-by: River Zhou <riverzhou2000@163.com>
---
 sound/soc/qcom/qdsp6/q6asm-dai.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6asm-dai.c b/sound/soc/qcom/qdsp6/q6asm-da=
i.c
index 57cbce2..ff98047 100644
--- a/sound/soc/qcom/qdsp6/q6asm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6asm-dai.c
@@ -92,9 +92,13 @@ static const struct snd_pcm_hardware q6asm_dai_hardware_ca=
pture =3D {
 				SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME),
 	.formats =3D              (SNDRV_PCM_FMTBIT_S16_LE |
 				SNDRV_PCM_FMTBIT_S24_3LE),
-	.rates =3D                SNDRV_PCM_RATE_8000_48000,
+	.rates =3D                (SNDRV_PCM_RATE_8000_48000 |
+				 SNDRV_PCM_RATE_12000 |
+				 SNDRV_PCM_RATE_24000 |
+				 SNDRV_PCM_RATE_88200 |
+				 SNDRV_PCM_RATE_96000),
 	.rate_min =3D             8000,
-	.rate_max =3D             48000,
+	.rate_max =3D             96000,
 	.channels_min =3D         1,
 	.channels_max =3D         4,
 	.buffer_bytes_max =3D     CAPTURE_MAX_NUM_PERIODS *
@@ -152,13 +156,15 @@ static const struct snd_pcm_hardware q6asm_dai_hardware=
_playback =3D {
 			.stream_name =3D "MultiMedia"#num" Capture",	\
 			.rates =3D (SNDRV_PCM_RATE_8000_48000 |		\
 				  SNDRV_PCM_RATE_12000 |		\
-				  SNDRV_PCM_RATE_24000),		\
+				  SNDRV_PCM_RATE_24000 |		\
+				  SNDRV_PCM_RATE_88200 |		\
+				  SNDRV_PCM_RATE_96000),		\
 			.formats =3D (SNDRV_PCM_FMTBIT_S16_LE |		\
 				    SNDRV_PCM_FMTBIT_S24_3LE),		\
 			.channels_min =3D 1,				\
 			.channels_max =3D 4,				\
 			.rate_min =3D     8000,				\
-			.rate_max =3D	48000,				\
+			.rate_max =3D	96000,				\
 		},							\
 		.name =3D "MultiMedia"#num,				\
 		.id =3D MSM_FRONTEND_DAI_MULTIMEDIA##num,			\
--=20
2.43.0

