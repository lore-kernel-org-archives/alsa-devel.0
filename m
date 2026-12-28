Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A47A606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=ov6qfJ7a;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jydDY+51
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 69FCD6029C;
	Wed, 30 Dec 2026 17:38:18 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 69FCD6029C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648703;
	bh=+ufgmYdTnxRjJnw1oj3fGQEgOurs0kzX0XUOL3N3mRc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=ov6qfJ7aFwfsA1yH7Zfrg5h/5vBkV0eW8Z/QvpI4v05Va9szhAdNL6pCkGBYP2mH9
	 6AS1cFO8Ig495/2MK4gg7S2Ohp7tIW2ooUcsXBynOGCN21QhTxtqkBV6okOAU3eHJq
	 qSp5mO6rV46wIUdfCHgq9CFM67hlh1asL+qeHxrg=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 3F3B2F80676; Wed, 30 Dec 2026 17:32:42 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 013D6F8978F;
	Wed, 30 Dec 2026 17:32:42 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8D325F80538; Mon, 28 Dec 2026 17:16:05 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798474565;
	b=IA+wVO4P+Vvh2cYyMRJlDuyjaFpH/Gg0OBouwq+DU7cRxbokb4qC0FUZCRSo7InOi+Bb
	 ZIdOn8PTLfHNrxxNm/jo42GMQnWUrF/aQ0KCUZ8yxOIpC7ZHAHMDieIEtvEndIRk0PBUo
	 JXPGp/C3hBFNm/n+QhJiEl0GNM1HruNtupVfBCjLnoaqO+a1OZDQJ0PZs7K9nZzCLvfAr
	 v2kAJLBjm+/QX5Uz5ax5pDVHb1zehozaId9RbIYD4BJfWHStbNJePfz1O6ysKG0bLBWxt
	 NNPLylVgPBb3uZYP0tlin9begkbbQ5X5xCwbAU0v59ouDOR4kVQkQvX9yOXC7bEjvbg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798474565;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=+ufgmYdTnxRjJnw1oj3fGQEgOurs0kzX0XUOL3N3mRc=;
	b=VqKCp95QfDe2CEaGt3buxnQyAu4Etu+W1F15q6vWBGz5HPWFmTG7LFsI7kyd8IsDLDJf
	 5j6ZDe/6wANY5xyUqWVoWt1/AsiEQB7FBYkyoptcHEtdFHePXe4DwzED+o+4lPZrcYxau
	 cJa+zpKopXSuQ6F8swsgHNbSXE0P1d7Ks5bFqxd/zVlWSxtA2kXSotOZ0qMGLDYI3AKMe
	 KbXm/qUZGwqLQA/0kFGthF+ZX5GRR3S9G/xpo7V3jgNWbzT0vsZZLe4Mp9lja3J71y0BO
	 E9JaM9Lg0GiJ8DXSX6Ezp0Z5DzH+6GXNyVAIGf0M1sLBXWklpYV18ANjuPVxnectV7Q==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=jydDY+51;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 82C30F80169
	for <alsa-devel@alsa-project.org>; Mon, 28 Dec 2026 17:16:03 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 82C30F80169
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=jydDY+51
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Yz
	G7jGhFsVKDjobl+PlfvUtz9QS1AtNS5MuLLSE3pd8=; b=jydDY+51OqrC8Bsb5U
	VMF1yDjQ4jG34YOUoyySs604d7EroLkf6CrWEmZ520zEp6qsdGWBG9gfFUtxFT0u
	eH0+m4BN/6vEhOcaOpyYeEYJ+0urmG+EjdcyX9vppK1SPfgGomncc8uWPhzFnvG7
	eyViXCs2bOwMCGKBx28Ysu30k=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id
 _____wD3P18+izJrDlSdRg--.28246S2;
	Tue, 29 Dec 2026 00:15:59 +0800 (CST)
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
Subject: [PATCH v2 4/4] ASoC: qcom: sm8250: cap Y700 playback to 48kHz for
 CS35L45
Date: Tue, 29 Dec 2026 00:15:53 +0800
Message-ID: <20261228161553.6172-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-v2-03-audio-cover-20261228@163.com>
References: <river-v2-03-audio-cover-20261228@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3P18+izJrDlSdRg--.28246S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKF48JFykJFyxXr18tFWkJFb_yoW3tFX_Ga
	1Yga1rZFWqyrs8A3yDtrsIyrW5XrZ2y3yqq3ZagF4UKryUtFZ5AryUXrs3WFWkWrs3Aw15
	W3Wqgay8ta4IqjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU1BbytUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7B9ZXWsyiz9dtgAA3x
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: DRXMEYFFOFUCMTG6HSKOLXP7E4ZXO7O3
X-Message-ID-Hash: DRXMEYFFOFUCMTG6HSKOLXP7E4ZXO7O3
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:32:02 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/DRXMEYFFOFUCMTG6HSKOLXP7E4ZXO7O3/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Signed-off-by: River Zhou <riverzhou2000@163.com>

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

