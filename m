Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F026A606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=SVBSjOxc;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OSsYjq7A
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 10A4460249;
	Wed, 30 Dec 2026 17:43:42 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 10A4460249
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798649027;
	bh=vpCLiESBEjGBUZlBmsHqwzxisvdR8mfcDjagpAnj/Tk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=SVBSjOxc2pAAJAt5NFInBjB+ISGflry5UsRHDeuZkuGBlI36ZocZyxbzF1SQSAcry
	 +nELzD/OueuMYDfjo2sosRlmHPIsXTzc6lAyWZf3WPPcpdDbbOx9rrQtI7xyg/qunR
	 cFskoOeDzod/Vy+EosBP10fAvrRPFvzMPIQ2K9eo=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 16531F899C7; Wed, 30 Dec 2026 17:33:38 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id B8CE8F899C9;
	Wed, 30 Dec 2026 17:33:38 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 6DA61F80571; Wed, 30 Dec 2026 12:35:10 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798630509;
	b=PGu0uo1WXhJYQCD5LEplQA5srdhB+dl/prblgsC2Pihg8chwhDQZRP435OfatB4VNAX5
	 VT2zP3vPDsxuUKzfVbaPC9eo5xaZdgydXLEfKXvMjjSki5Bf0sZ16JWgObEEOuqTFrDmu
	 Iy4J1mI+cZQQpyfMSR98QvOX/MiKuU7KTcRDFpgNLiUNqTOk5D2Z+EuPZeCItNzBLQ3Jl
	 Th5K3yloPXtsyAkQz5OBAWJKkq67Qfz/WVpZxjKySV0xtYxtLxVXeULBz7wEucCm2JqIa
	 nlsbDoGg/fPYFIhLNcqHrZY1pVmhCCefjnQpDGTFNayWxwi/1D/I9TaI6IwvHw/DA9Q==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798630509;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=vpCLiESBEjGBUZlBmsHqwzxisvdR8mfcDjagpAnj/Tk=;
	b=JI1Gi5BvwrWYSHKqLVAIXwSRBm5F2tckrrfXae3xEsJLHLdMAwwiUjHKUTJmBhgt65+3
	 ZQ+gfZgNXT7wd+QLCp+KsHzdqk45D99Chn+ZyLVWV8VWc8/GQhB8dy9xTqMqGeui336iX
	 YmTJDsVBCsSGdK3KEowDiEAMMDxvgauLHPEB497f4PQqsVdMSFVMx0dkzPD6Uz7ULj53T
	 y5Tn8mK87Rx68WMApyk9j09Nq4SQIz7q2dXqOTcuXWgnAltLiiC7VXDJhnpcJMY1i24E2
	 +6pD8DkvZN4UVXyQsvA5XrMKEyusZ8Zq8ck2xwry0A0lDFqZg9gFsK2zv6ZkGU3L/1g==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=OSsYjq7A;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id B257DF80510
	for <alsa-devel@alsa-project.org>; Wed, 30 Dec 2026 12:35:07 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz B257DF80510
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=OSsYjq7A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=vpCLiESBEjGBUZlBmsHqwzxisvdR8mfcDjagpAnj/Tk=;
	b=OSsYjq7AE0pJVlmYCc3GnnG63ZFtznM5bZYdZQxIa2VgmZ7aHkmcIGvgMAnB27
	UxMqjqJUoWY+Fk+CCDcgB+uyY4DB6ABVDE/ryQyVyZNwwbKFYuOJyfNqkDpyPljE
	DXdfavtQU3D2eda9E9AA6MrdJ7U3vBtqQk3C+mS2EHwmk=
Received: from NUCI9.lan (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgD3UXVm7DRr7EoeNQ--.63134S2;
	Wed, 30 Dec 2026 19:35:03 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, pierre-louis.bossart@linux.dev,
 srini@kernel.org, david.rhodes@cirrus.com, rf@opensource.cirrus.com,
 lgirdwood@gmail.com, broonie@kernel.org, perex@perex.cz, tiwai@suse.com,
 i@seaslug.moe, gregkh@linuxfoundation.org, arpith99@gmail.com,
 hverkuil+cisco@kernel.org, sakari.ailus@linux.intel.com,
 linux-arm-msm@vger.kernel.org, alsa-devel@alsa-project.org,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v7 0/1] ASoC: qcom: q6asm: allow 96 kHz capture
Date: Wed, 30 Dec 2026 19:35:02 +0800
Message-ID: <179863050229.17652.1734249037030575295@163.com>
In-Reply-To: <179862194654.9920.5140754385607753267@163.com>
References: <179862194654.9920.5140754385607753267@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PCgvCgD3UXVm7DRr7EoeNQ--.63134S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cw43CFWkWr4kAr18Gr1DAwb_yoW8ArWkp3
	95Kw13tr4Dta1xArsFyw47t340krWkKwn8G3WrW3yUC3s8GrW2qr92kayUCa47ua1fWF1Y
	va1Sv348A3y2v3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UvZXOUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wc8QGs07GdaxwAA3Z
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: CDZDZAPWNWJOA3LBDQNKI2JAT6MFVIEA
X-Message-ID-Hash: CDZDZAPWNWJOA3LBDQNKI2JAT6MFVIEA
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:32:21 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/CDZDZAPWNWJOA3LBDQNKI2JAT6MFVIEA/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Hi all,

I am withdrawing the v7 q6asm 96 kHz capture submission
(<179862194654.9920.5140754385607753267@163.com>) from upstream
review.

Jiekai He pointed out that the capture DAI rate-mask expansion in this
submission overlaps with his published WIP patch (0042 in his TB-9707F
tree, published 2026-12-13), and that the same changes are already in
patch 0041 of the Y700 tree under his authorship. The DAI rate-mask
changes in my v1-v7 submissions were derived from that work. I should
have identified the overlap, credited the original work, and coordinated
with him before submitting. Submitting overlapping changes under my own
authorship without doing so was wrong, and I apologize for it and for
the unnecessary review burden.

The v7 submission also changed the capture snd_pcm_hardware rate
constraints and rate_max to 96 kHz. Extending the ALSA constraints does
not by itself establish that the DSP supports the advertised rates; the
DSP protocol, sample format, buffer calculations, and actual captured
data must be verified, and runtime validation of this exact upstream
mask was still pending. A local build/checkpatch and testing on a tree
containing other patches are not sufficient evidence.

I will not resubmit the overlapping q6asm rate-mask change under my
name. The prepared v8 series (not sent) is also on hold and will not be
sent. Any future work in this area will be independently developed and
validated against the target upstream baseline, will state its
provenance and prerequisites, and will be coordinated with Jiekai He
before submission.

I have dropped Jake Steinman from the Cc list on this reply and will
not CC him on correspondence intended for Jiekai.

Thanks,
River Zhou

