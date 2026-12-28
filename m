Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C007606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:37:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=UJaOjVBO;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BpW8oueW
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 6785960248;
	Wed, 30 Dec 2026 17:36:58 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 6785960248
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648623;
	bh=yr2D+q/35W4If0LxQYcNHt3qNytiCVSemrmb8Zq5s6U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=UJaOjVBOySCXtaKljauuw6Aju2vOEkvQJzf3f8RDThIjmJCN30/f9WhtUWoqG/1vO
	 UHNmH0TdsLJEgmISbVWAyVdVUHcKybXEKenWnI+iePbFBaefQ1N48Zue8XL9rgdzaX
	 dAKhZz4NfgbbUurgQ5vI6bh91UiP2dncFgh8v2Ec=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 6308FF8970B; Wed, 30 Dec 2026 17:32:28 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 08F7CF8970B;
	Wed, 30 Dec 2026 17:32:28 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 83020F80538; Mon, 28 Dec 2026 13:51:28 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798462287;
	b=sB2EKo5ZTEbx+oj7EL/zmg/fzxWgXMqLXWIYgM3zJQCkWB5myOlLQpV1VloAp2Gr8UvJ
	 T5wkxysexUV5TmX1nwK8zvBUaFID5c4O8xYUJFLMWeLh1hi1LRAbIg9Vsvk0thxZJ/XEw
	 xSK/AEfGTBwnXLZoVlG4IDoEICJrP+9tYaj1RpUm9Z+1zzprTXb2iun60oe2eymArZFoc
	 1UgpmjS5evsM2YA9N0YKQBD03m+PSuzqR9YOha4VUxRjrM5PXLUEz1ahth2qBNoNQuPMb
	 9YFBqE58FknJTUSaQadI+9P0qKf8HdifbQqdfJgjghgVlZC+dpUImy5Gw8CO6j3EhLg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798462287;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=yr2D+q/35W4If0LxQYcNHt3qNytiCVSemrmb8Zq5s6U=;
	b=ml6DJjkNlJrCItYCQ3jZiKdiVslw0Kh1V8Dy5uy93BqI+bA9vTeH1Un6n9fkXWN0Ucuy
	 vSeoHKT6JTbpgFEYzLIeJZp+16Hqz+l1fqh+OvYUOLdo/nSyd4HJKRsOVXHtBPrFn0SBi
	 K3NC+4cK89xzWA47QHuNqBQefLyaXrDJYMxBw/q8Tkjs+DLBYQGwkUR1owBnIn856olx+
	 cPEb8GgbAU2JFoZToLieaol09ZhZ52Rh8/8iKZF48qZhdBpqrk0L07mhRkuZnhtwxBfJ4
	 pBuot/i3NEQRKD4ON1fC87O4r9MdWHIFQin9EzJoSbiSBTiL3E0l9WZXX5sRGtrn45w==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=BpW8oueW;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 1A955F8025E
	for <alsa-devel@alsa-project.org>; Mon, 28 Dec 2026 13:51:25 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 1A955F8025E
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=BpW8oueW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=cb
	hx/X87tQF4ilUuPVbZJlTGhD+zQF66BkIg4VnTKwk=; b=BpW8oueWW0GvrIQ6lL
	gChfk4uG76JdkMinEscUh2ytExytMRva8k8jpHKfgWW04Zl6TVCyoQevI1Ol5GUA
	7/0GfS+ayH/AFU0SiegzBBNAPx/sGgWRBbRLzgUw/3P0s+dO/V3ydOUfCB2L98Yd
	oT1aejjivKdqi8dS8V+v24mh4=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD3P55JWzJr5A70OQ--.4844S2;
	Mon, 28 Dec 2026 20:51:22 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	srini@kernel.org,
	david.rhodes@cirrus.com,
	rf@opensource.cirrus.com,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	i@seaslug.moe,
	j@metarealtyinc.ca,
	gregkh@linuxfoundation.org,
	arpith99@gmail.com,
	hverkuil+cisco@kernel.org,
	sakari.ailus@linux.intel.com,
	linux-arm-msm@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 4/4] ASoC: qcom: sm8250: cap Y700 playback to 48kHz for
 CS35L45 protection DSP
Date: Mon, 28 Dec 2026 20:51:17 +0800
Message-ID: <20261228125117.3969-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-03-audio-cover-20261228@163.com>
References: <river-03-audio-cover-20261228@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PygvCgD3P55JWzJr5A70OQ--.4844S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7JFy5Zw1kXw4kWF4UGFykZrb_yoW3Arc_Ga
	1Yga1ruayqkrs8A3yqqrsxtrW5ZrZ2v3yqq3ZagF4UKryDta95AryUXrs3WFZ3Wrs3Aw15
	u3Wqgay8ta4IgjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU0gAw7UUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7ApQVGsyW0rosgAA3w
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: EZVZNQNVMIJXCKZI7TGFUE7IAUT5YY55
X-Message-ID-Hash: EZVZNQNVMIJXCKZI7TGFUE7IAUT5YY55
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:31:47 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/EZVZNQNVMIJXCKZI7TGFUE7IAUT5YY55/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

---
 sound/soc/qcom/sm8250.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/sound/soc/qcom/sm8250.c b/sound/soc/qcom/sm8250.c
index ba93032d9..2e74ba8a8 100644
--- a/sound/soc/qcom/sm8250.c
+++ b/sound/soc/qcom/sm8250.c
@@ -76,6 +76,10 @@ static int sm8250_be_hw_params_fixup(struct snd_soc_pcm_runtime *rtd,
 
 static int sm8250_snd_startup(struct snd_pcm_substream *substream)
 {
+	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK)
+		snd_pcm_hw_constraint_minmax(substream->runtime,
+					     SNDRV_PCM_HW_PARAM_RATE, 44100, 48000);
+
 	unsigned int fmt = SND_SOC_DAIFMT_BP_FP;
 	unsigned int codec_dai_fmt = SND_SOC_DAIFMT_BC_FC;
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
-- 
2.43.0

