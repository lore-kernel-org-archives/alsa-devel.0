Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 716E3606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=FhsoSiCX;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RtuiE6Qc
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id E3F7260226;
	Wed, 30 Dec 2026 17:33:20 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz E3F7260226
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648405;
	bh=285nFev7W3OdAPGHrT06kLdDSF4AGVbIEKk6hpErJj4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=FhsoSiCXO1YhgqFibx3N3FCbUYHOnom7N6Cc0Y064Dka4/yqtX4HPF67ZQ0XsdZBA
	 cvYU3gVEciF97qKB1ce6dm5gdjiNaJRe9OjySQiG1cD/tkrAdVkiqL6rGuwpcvASA+
	 xCtbXr8MJ8yPmPxgXV1/oeE/8S/jUOVJW94XOiRw=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 597B4F806D1; Wed, 30 Dec 2026 17:31:50 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id D1CB4F806CC;
	Wed, 30 Dec 2026 17:31:49 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 13E18F80544; Mon, 28 Dec 2026 07:29:53 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798439392;
	b=HYslOmgM1ZMK99UsPfdSu9w/JEfT0MZ9IuktNITjGKzkSvL6EdtreK7Qm9H6n0Q9/6vQ
	 c2Hr78RYzowd9EMINDBZjWpFnfEv6qJkibFxQoyi2YUsWHcmwRinjKRs7LC5vfct2ecn6
	 KCbt/AcTEndaO5td6XDvFCxAjmW+ahFxNki/G2TeHVd8VQSAvn2/Cp2igfqHmo6lOxW9a
	 2bcjn5SBw5t/aDtRxprsxoIiFvRQ5SJmnHiqCj9Afzcup88fskIjuQAjAU5jrvT9f3L0x
	 8+WrbEFvSZHXKDp/ykAsEO2z6LRxSJBlf82lcFYvZBDyqk5Lv8jDvOf6Yg98hkBqNTQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798439392;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=285nFev7W3OdAPGHrT06kLdDSF4AGVbIEKk6hpErJj4=;
	b=oX94m1zoG+8xVUZo9ZGzrmuJ9nPUuCN5kODwV5AqLFUc6G2IFDEFPboYAmNm+zlN90zB
	 1AwfYu6wlKYIoEIfnHd+pJGgwMOGfqinGbaIcVdE467laroXQGGq7ljDkZZpOXr7d2Ngc
	 znot4ctunwxaP2A4l/NtdTpOGHrJyEwYysuvXXS7P2vYT8he8BJP3GvQSc3A69jW6khZP
	 7knfRcLzdqb7mUq8+la7958jknTgu7yBgawR4k7/zxqw98StZnn2S04p0jlGy0b/1Mb4w
	 Ps62zXuxeRht8MhOQ3hzmSyQGIesyTmUXcPa1HFokk87fwgzdAKWKv1ShrUnXT2uv6w==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=RtuiE6Qc;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id B6A07F8003C
	for <alsa-devel@alsa-project.org>; Mon, 28 Dec 2026 07:29:50 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz B6A07F8003C
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=RtuiE6Qc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Am
	fRysucPc+qx+yJCKtxurpJmtl+a3VBx87ASeQGhM4=; b=RtuiE6Qc/gCotebONt
	jyEZXCwj7/RM8PmiWKtcX3vrmg52pS89qRALFAJWN3Nr3Zwscxi2F+6BGsU7JnFQ
	9iDmZpU7hfE4+yMivDgdDm4CPugkYakCDmuKcQn3LtiR0G5MrGikqwEq9HP88SCx
	/lr3IOLFS1Nlls7gSmqcfELm8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id
 _____wD3vx_ZATJr6yplRw--.56112S2;
	Mon, 28 Dec 2026 14:29:46 +0800 (CST)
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
Subject: [PATCH 2/17] ASoC: qcom: q6afe: widen cdc_dma_cfg.sample_rate to u32
Date: Mon, 28 Dec 2026 14:29:42 +0800
Message-ID: <20261228062942.1786-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <03-audio-cover-20261228@163.com>
References: <03-audio-cover-20261228@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3vx_ZATJr6yplRw--.56112S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF1rJr4kuF43Ww1ktFy5Arb_yoW8JFW7pa
	s7GwsrGrWkJFyfC3Z8KrW5Ga40kw1rGrZrJa10y3yUtwn8ur93urnIv3Z0kFWUJryDWFs7
	XFWjgrn8Ja9xJa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jSc_-UUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xrd4WsyAdrrrQAA3J
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: PCVRYZZUQF7F6VNO3MIDNEHBQZR4VENI
X-Message-ID-Hash: PCVRYZZUQF7F6VNO3MIDNEHBQZR4VENI
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:31:34 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/PCVRYZZUQF7F6VNO3MIDNEHBQZR4VENI/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Jiekai He <i@seaslug.moe>

struct q6afe_cdc_dma_cfg.sample_rate is u16, but the value written into
it comes from params_rate() (unsigned int) and is then copied into the
u32 sample_rate field of struct afe_param_id_cdc_dma_cfg before being
sent to the DSP.

For codec-DMA ports at 96 kHz or 192 kHz the rate does not fit in 16
bits: 96000 is truncated to 30464. The DSP rejects the port
configuration and q6afe_port_start() fails with -22, which surfaces as
snd_soc_dai_prepare() returning -22 for ports such as
RX_CODEC_DMA_RX_0. Rates up to 48 kHz fit and have hidden this.

The field is only accessed by name in q6afe-dai.c and q6afe.c, and the
packet sent to the DSP is built in the separate union afe_port_config,
so widening the field does not change the wire format.

Signed-off-by: Jiekai He <i@seaslug.moe>
---
 sound/soc/qcom/qdsp6/q6afe.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/qcom/qdsp6/q6afe.h b/sound/soc/qcom/qdsp6/q6afe.h
index 0b8c3ec13..1ac70eb62 100644
--- a/sound/soc/qcom/qdsp6/q6afe.h
+++ b/sound/soc/qcom/qdsp6/q6afe.h
@@ -197,7 +197,7 @@ struct q6afe_tdm_cfg {
 };
 
 struct q6afe_cdc_dma_cfg {
-	u16	sample_rate;
+	u32	sample_rate;
 	u16	bit_width;
 	u16	data_format;
 	u16	num_channels;
-- 
2.43.0

