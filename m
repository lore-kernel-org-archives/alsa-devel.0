Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C724606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=rwn1eftF;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iSnEemqO
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id BBDC46027B;
	Wed, 30 Dec 2026 17:38:01 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz BBDC46027B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648686;
	bh=+4Fv7RpWD08KP9cuCecaykwDMFD2GO4FVYkrXmElfLw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=rwn1eftFpSNlAQD6VntKlStD0tw9XupXAKaysgnl85H4esPHBCR8JNbGjyZ4mFO5q
	 L8ad+tLB6K3iul4RXV0jUpjWG8fBvMM3mjngpvQdqxfmK9b396ndRjgBRK8HsN9KCi
	 RzBnEY9qyc3r0MshukNXjUJcahnVOVtByr0eC310=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id E1A39F8977C; Wed, 30 Dec 2026 17:32:39 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id CA628F8977D;
	Wed, 30 Dec 2026 17:32:39 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 3A707F80538; Mon, 28 Dec 2026 17:15:30 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798474529;
	b=a5IfF0607Zh7Szrpjj3DHEDz5XFePUYXNMqqpU8bclBVcSgDyoxldc42pSJlAnphr298
	 1SdXsbWMXVqCQZ6hJNKSXZJp5vYLAyfl5uHldoF0e/lyrn9QBTZAsuAl4LKK/vYSCuBt6
	 Fj9/wSXQPwok/MAZrehkFchKt+TYv/PRV5ULFWU9fWD3bsovVcrefjkQyEkp7pDWhEcEc
	 TyHlHzaACvTL5Nm3dKHV6VCRQzehD0wm5Rzq/ECqEFDDbOsVenzYq60Po9z2gnsMWshTx
	 ZAu+i5lbqtZW549pZoqq9GT2iT0E0XH4QX0t5eTvjKf4MMIITc8S87vC4novVY25nnw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798474529;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=+4Fv7RpWD08KP9cuCecaykwDMFD2GO4FVYkrXmElfLw=;
	b=X+Pz3JXLnFgs8i+Odcl3qq55NhfFItGnKc5eM+pzCzz8HP3hb0gyZG4RmJ8PUjZbw9aL
	 t3GsTeLcgeXgLaqPFxLpK3o15SRPy0Azm9OlnmIcQC4yeuU3rnfNBM+MqrZSxE0GGKdG8
	 FCxmMpjNRWVEiYSJQ9xBwZkzpEkfZa6ZKJK4WiCprxB4WNehw+l8QXw0ZRdK9o0TwxrFR
	 v1q/Yip2fXel8LZpsuXj430yA4opAnYFMkEk4VQvBOaH4jJ4iPDqdUrJ2xUssOWTHg0vc
	 rveKEo1b7dD9qeLot6J2nLqdxLtMQf98LADFtHdosI2ffli3j9sATKXrugynEaGRd3g==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=iSnEemqO;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id B8521F80169
	for <alsa-devel@alsa-project.org>; Mon, 28 Dec 2026 17:15:27 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz B8521F80169
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=iSnEemqO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=jN
	PpqXu4hNDdZA4OYNM4A1wdqDWbt1g2Ce7JJVQ0Eeo=; b=iSnEemqOGpYJT5/ibj
	UK2r618C2GFBoiWifqTjFhCykXYeRaMxn1f80ACNA45CMO4ZY7IziP9NwfHd6mgU
	NpaQPRtN3OIewdB/4BBrYub4d8xtYhnf7vFOwIPr0DJxFmb2R6BacbARqWq7AE2J
	CGybUOzAOYWNBnVebTBLAgs6g=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgCXj6UaizJre0ANOg--.7441S2;
	Tue, 29 Dec 2026 00:15:23 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	srini@kernel.org,
	david.rhodes@cirrus.com,
	rf@opensource.cirrus.com,
	linux-arm-msm@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 3/4] ASoC: qcom: q6asm: allow 96 kHz capture
Date: Tue, 29 Dec 2026 00:15:21 +0800
Message-ID: <20261228161521.6158-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-v2-03-audio-cover-20261228@163.com>
References: <river-v2-03-audio-cover-20261228@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PygvCgCXj6UaizJre0ANOg--.7441S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7GFWfCw1xCFW5KF4xtw1UKFg_yoWkAFXE9w
	s7GF1xX3y5WrW7Z3Wftw45AFWjgF47Za48Kw1Igrs7J3y8A3y5J3Z7twn5WrykuF18ur45
	Kwn8Xr9aka42qjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU1vD73UUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7BtQVGsyixtaKAAA3I
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: V2SZCQBQABO6WTIEDJONIENAJSHIJFPT
X-Message-ID-Hash: V2SZCQBQABO6WTIEDJONIENAJSHIJFPT
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:32:01 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/V2SZCQBQABO6WTIEDJONIENAJSHIJFPT/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

The capture snd_pcm_hardware advertised rates up to 48 kHz while the
lpass-tx-macro already supports 96/192 kHz and the WCD938X TX rate mask
includes 96 kHz. Raise the q6asm capture snd_pcm_hardware rates/rate_max
to 96 kHz so PipeWire/WirePlumber can use the default 96 kHz/24-bit
target for recording.

Signed-off-by: River Zhou <riverzhou2000@163.com>

---
 sound/soc/qcom/qdsp6/q6asm-dai.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6asm-dai.c b/sound/soc/qcom/qdsp6/q6asm-dai.c
index 44a047f82..3c7829d9f 100644
--- a/sound/soc/qcom/qdsp6/q6asm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6asm-dai.c
@@ -98,9 +98,9 @@ static const struct snd_pcm_hardware q6asm_dai_hardware_capture = {
 				SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME),
 	.formats =              (SNDRV_PCM_FMTBIT_S16_LE |
 				SNDRV_PCM_FMTBIT_S32_LE),
-	.rates =                SNDRV_PCM_RATE_8000_48000,
+	.rates =                SNDRV_PCM_RATE_8000_192000,
 	.rate_min =             8000,
-	.rate_max =             48000,
+	.rate_max =             96000,
 	.channels_min =         1,
 	.channels_max =         4,
 	.buffer_bytes_max =     CAPTURE_MAX_NUM_PERIODS *
-- 
2.43.0

