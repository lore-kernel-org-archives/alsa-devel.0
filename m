Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE27606A692
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=JEVZ2m1N;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jDH0Pqw+
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id C2D7360245;
	Wed, 30 Dec 2026 17:34:11 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz C2D7360245
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648456;
	bh=s9jgzkXCXlsJq0RLaP+lN11qNUV9oEzfdDvE90loMGk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=JEVZ2m1Nr5DuHbkVHEq7EjTGIcKXQOyLtCmtxB0FVXfEfVYzyE+jIyJQ238EBszmT
	 aZcccyG3Tv8/+D7wBk5PK+lPVS/vYe+JU3dPHdZnLvsVgW4WeJdgTjYWhpIatkihA6
	 BVq/B7ayxCNPk7tmPIdziApIg4XGo1r42RKuwaUI=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 73EB3F8060A; Wed, 30 Dec 2026 17:31:58 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 1E391F8074B;
	Wed, 30 Dec 2026 17:31:58 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2CD71F80544; Mon, 28 Dec 2026 07:29:58 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798439397;
	b=GFKJOx8cPVu0mEEK3tyoQPdBQqiBkz9sMl8fGaaBHEnsv2FZmzfSIy2IgmifaXK/1ROS
	 xmH5fz+iekrfG9DVDAfpCgR5mE21RPzMADm0RPMa4KiYA8sGbS0CQBo4U2V2stAw1rt9K
	 kIkoKVeERc9j87/LLYi1pjojuQvIdA6PFHhkNnC6ibbP6y1kXsWl/Kz/767wGY1dvvqMA
	 GeIIZLChU5uaZ+dBqfw9/vfARqdPhd1wGY4+AnTgM+NpT2Q4WSQMuzCJaKomj+Gs5yeLE
	 m2c++YbDob2iehtVt1/Z2G6Tub8ebKVVLDaZgqtP8xhYV/GaaoxwaqKVU1bTfCE+LOA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798439397;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=s9jgzkXCXlsJq0RLaP+lN11qNUV9oEzfdDvE90loMGk=;
	b=dgzOOyLQkwVqffrICw+GtMRc22KSStwtuNo/F58NxJDQNeKCdTCCnYKXaGzDRXZL4hUA
	 FhljtHvkn/cuKPwMJUTYAdcekUM1jpBhaRyxwfMw4ykuc5o+pU2Ib78St5auUnJT2ymEX
	 EOzjRtvkeJQ7byQKCMNlXf0/i+6QNGDsJ169YJG2tF+ShAOhsr88w6negC4DfhYl+3bhD
	 yMfEjS4g5JWO9dKShphAz4uo/vYHkKmy4IUTiyu2DgTULdEJQ3S9x2HbV2yNxXz54bRPA
	 UUCXtjOtg7i+Q/E3WymFcKra75f39VfKrC5IONlavUHZcaLmPjqI6WQKElvHUlO9bew==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=jDH0Pqw+;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id C8A9FF80544
	for <alsa-devel@alsa-project.org>; Mon, 28 Dec 2026 07:29:55 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz C8A9FF80544
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=jDH0Pqw+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Hi
	CCDP4Xtc+BbIC38PE/8HyCqKqwZsOr5qPLPZT4+rs=; b=jDH0Pqw+yrZCBQcPvL
	pu/ipmIhsqz9wPuPC8X9o8bMCAMH2dX3/KgHfo/e14o45Blb6o5Q0KuRlvZXUu2+
	LPCWZguvVRCjGYvoGTJXmaG1c6ts0E9hJXC0tCH7CqYzxU5irkrlToTwfoX8LJfi
	6SH1+z8mRDQ2B3ClTaevj/Avs=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgBnZ3DfATJrh16RMw--.13053S2;
	Mon, 28 Dec 2026 14:29:52 +0800 (CST)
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
Subject: [PATCH 5/17] ASoC: qcom: common: set ignore_pmdown_time on DPCM
 frontends
Date: Mon, 28 Dec 2026 14:29:48 +0800
Message-ID: <20261228062948.1828-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <03-audio-cover-20261228@163.com>
References: <03-audio-cover-20261228@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PCgvCgBnZ3DfATJrh16RMw--.13053S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJr17JFyDZw13XryxZFW3trb_yoW8WF4Dpa
	s2kan8CayxtF109a1ktw18Xa4UXa4rAFW7Aa1DCrW0ywnxWryay347K3sYkr95Wr93Wr17
	Aryjq34rWF98AFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j-jjgUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wDf42syAeDspQAA3m
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 63FXUJPEBALBFSZE6FY5CSDFLELYKCFR
X-Message-ID-Hash: 63FXUJPEBALBFSZE6FY5CSDFLELYKCFR
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:31:35 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/63FXUJPEBALBFSZE6FY5CSDFLELYKCFR/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Jiekai He <i@seaslug.moe>

qcom_snd_parse_of() sets link->ignore_pmdown_time = 1 only for DPCM
backends, leaving DPCM frontends (which bind snd-soc-dummy with
.use_pmdown_time = 1) on the default 5000 ms delayed DAPM powerdown.

During stream teardown (hw_free -> close), the frontend DAPM widget
stays active through hw_free, keeping downstream WCD9385 headphone PAs
powered while qcom_snd_sdw_hw_free() disables and deprepares the
SoundWire stream, and only powering down the PA in close() after
q6afe_port_stop() and sdw_release_stream(). This defeats WCD9385
hardware CNP ramping and causes an audible teardown pop on suspend and
rate switches.

Move link->ignore_pmdown_time = 1 into the shared DPCM block
(if (platform || !codec)) so frontends power down synchronously before
SoundWire/AFE teardown.

Fixes: c149982c0176 ("ASoC: qcom: common: Parse common bindings for QCOM sound cards")
Signed-off-by: Jiekai He <i@seaslug.moe>
---
 sound/soc/qcom/common.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
index 83b745f61..6eb538b3f 100644
--- a/sound/soc/qcom/common.c
+++ b/sound/soc/qcom/common.c
@@ -299,7 +299,6 @@ int qcom_snd_parse_of(struct snd_soc_card *card)
 			if (platform) {
 				/* DPCM backend */
 				link->no_pcm = 1;
-				link->ignore_pmdown_time = 1;
 			}
 		} else {
 			/* DPCM frontend */
@@ -312,6 +311,7 @@ int qcom_snd_parse_of(struct snd_soc_card *card)
 			/* DPCM */
 			link->ignore_suspend = 1;
 			link->nonatomic = 1;
+			link->ignore_pmdown_time = 1;
 		}
 
 		link->stream_name = link->name;
-- 
2.43.0

