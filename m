Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB4FB606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:35:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=mwTYxrO8;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=awEBRPEZ
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 3C2B260229;
	Wed, 30 Dec 2026 17:35:52 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 3C2B260229
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648557;
	bh=Ui2p4h/Tv6Q+pPO5UtTVUTvnMlH2L+4jO61HHRCpx78=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=mwTYxrO8AGieXArkVrFf90hNCXP7gTx5SIdQfgLaKOrD+BEzNucZ9eqBcg74bkSSO
	 qNgpUrUrRgACY2xPSTeviPNNwkv1WFbghd+3YnNCeljj78fXbJ8t4XETY4+gSsJAaK
	 XZ3PKCAh9wKPosZ2di7pinIHGRFsiDpMS6ovzdzA=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 6928CF80C96; Wed, 30 Dec 2026 17:32:17 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 1F417F80C8F;
	Wed, 30 Dec 2026 17:32:17 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 25B99F80538; Mon, 28 Dec 2026 13:49:29 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798462168;
	b=Z7s+/AjHVOXbRKQyzeanBeUl/8g5n/KVc/1OHYte0WPaGzJBV6mPw43FU3PYzZ/XD83R
	 KtyihRiqdl7yrA1mOkAQF/BGCo8CbeDXvS2WQanUhpMLkHCLtVKDUgmNG2z3BQ/ciSqrM
	 GISapmhW431M8RGyq04YRmTibyeq2FsCodk48HDq48lVikuZO2vfi1hoiLkj0id2GSb6p
	 aV2cpOUInTBQIxoOiNWIgBZcMbLJOgvFvJWtSAPAvS3Fx9tcFlFDEQz1BqRm3Du3dR3qm
	 IQ0oX5VYk157Uk+9hIPn553SX4oBoZQbQPsHFVtLpA4RtGNR6/yyTvZiY5Ytie+YlaA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798462168;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Ui2p4h/Tv6Q+pPO5UtTVUTvnMlH2L+4jO61HHRCpx78=;
	b=EJrw0S58Wooa5xLuibL6agjUVCC6r6A2s4wYYJSlYpCmvTssMuXdBJvjNQD9O0pxhUZg
	 gjVUz5QesiRBSny+n7h4j80Ep/41YPZlsXB/Zfpky2wN+nS5t/34LoEVKCUydOebAmYDF
	 Ks/bUsHzQ1ONqvR4oagE6z6o7MWp1htiq5S9DPxMUYNAX6Zv+lf9gPasyJdFfpjmntoSM
	 nz691GIBjGVsQrTT7KiZj7Cjcc9yAMyENO+GGsbkJf3IVFdD1SgXj8MMYVFGbOZvymKi+
	 53vRbdkwml3SHRawu9Y6nNXywPLuQBFd5REk/wR/OQDDXoRWZ1jK4n8RGSFwDTzrFvQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=awEBRPEZ;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 59A73F8025E
	for <alsa-devel@alsa-project.org>; Mon, 28 Dec 2026 13:49:24 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 59A73F8025E
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=awEBRPEZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=Ui2p4h/Tv6Q+pPO5UtTVUTvnMlH2L+4jO61HHRCpx78=;
	b=awEBRPEZTrDids9GALWD5gnmRDrOhb6+gjz6DFyjj1hW6SCTXoEcim+ndDcqg3
	2e774/88nMB61R801PVOf6+NON0EaLwq5n2ECTZ6klA3ZTzQzneeg4rj256oSVBv
	MOGBsNrwbeJEegPCDCPVhDMhGAVOzvDaaybS+W9l/k7Zk=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgDnj4TLWjJrcV7DMw--.22274S2;
	Mon, 28 Dec 2026 20:49:16 +0800 (CST)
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
Subject: [PATCH 0/4] ASoC: qcom and codec fixes for SM8250/Y700
Date: Mon, 28 Dec 2026 20:49:11 +0800
Message-ID: <river-03-audio-cover-20261228@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PCgvCgDnj4TLWjJrcV7DMw--.22274S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUstxhDUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wwxNWsyWsypUwAA3W
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: IEC5KNOYHTYFZ5IUCGO7MLHGK5VVEN55
X-Message-ID-Hash: IEC5KNOYHTYFZ5IUCGO7MLHGK5VVEN55
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:31:46 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/IEC5KNOYHTYFZ5IUCGO7MLHGK5VVEN55/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

This is a corrected series containing only patches authored by River Zhou.
The earlier mixed-author series was withdrawn.

ASoC: qcom and codec fixes for SM8250/Y700

Testing was done on Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC)
with Linux 7.3.11 and the corresponding board support.
---

