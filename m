Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B36C6606A31A
	for <alsa-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=P8u+O7ZS;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=V9+9t+7z
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 43FB8601E8;
	Fri, 11 Dec 2026 03:12:29 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 43FB8601E8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796955159;
	bh=3MfySlyVTGUAxmh2hOTf1cBalHJYzW3mXxhUfFJRPuk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=P8u+O7ZSpZcxRMuY3uyF9oWOovtUAk+HiZsLvl5T2JjwbYTz03L1qGH3kYwdpGVEI
	 lRgVY4x/uLB3ZQnsEekw4aGhTAvSpY80xn5IQOuZ9MRjjF7Ly40/9RnlF/v0kY4V+G
	 0SJEy9MW9MMwCXiUh4zCcrNRXhyg1ulhaJtNIwJY=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A687EF806C1; Fri, 11 Dec 2026 03:12:05 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 60494F806C5;
	Fri, 11 Dec 2026 03:12:05 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id CBA95F80537; Fri, 11 Dec 2026 03:11:59 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796955118;
	b=iCFygiXYL3E1701mx2NFIlDkSPJniXa+0gdRofoJLYX/sV9X1WrTDkvdMsUDviS7sCTy
	 q2l3mV2ewwdGYrQ+smvFAhJuaQcr4iKNLDdtwwE8feJbCAycBKcrrJ7YI9d3Uup4Z+vOa
	 VEexC51ExstT6S8BcVm3YV47X3QAzXm6XXJ5MsNlNEVA9ULBjt6kRQ9ifli7iuGhgDLsA
	 cfWcipgDiqdX6oLlkrvwekQuCzkYxvEaLHdul1GMWUgATsOwg8CjMBnZHSQtD8i8pbebr
	 D0FeLtQUNQ6fWwnR0PSUoQFlB0WosztDeW/KUwyjMy4DBEESP5o93rb7DcUdzuVNwUg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796955118;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=3MfySlyVTGUAxmh2hOTf1cBalHJYzW3mXxhUfFJRPuk=;
	b=MmjGBtkxBmyVqdEU27OoB8rT2yEAOn190Zv+rkTDc699dHYmb85WkNYrxvSA9SIk+USX
	 6yvlRUn8gmeY+SqHcWUYlvgLzhECTLcEf3u1f6V/vCpH1B/FTbRWNrV38ULryjvLTTcIE
	 KqBdDuxl8W71tyiCvIiHtj5fYVbQ65/cDtqsdjQ53Ze7i8lew5SyoTSKRbw6+8aqkbMVC
	 5YzEh/OoaprwjNIWsB2x48oFxhkEg8I44fCXYobcMqPiPazkG5ADb35VPcFFbM+OGwveo
	 8jm/Qsavu9sWVKpLzIZGI7GG8S5o90CXehpwRACUlxpUxpbEDALrMjXa/5TCYDwUm3A==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn
 header.a=rsa-sha256 header.s=dkim header.b=V9+9t+7z;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by alsa1.perex.cz (Postfix) with ESMTP id 14BE3F800D0
	for <alsa-devel@alsa-project.org>; Fri, 11 Dec 2026 03:11:53 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 14BE3F800D0
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn
 header.a=rsa-sha256 header.s=dkim header.b=V9+9t+7z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=3MfySlyVTGUAxmh2hOTf1
	cBalHJYzW3mXxhUfFJRPuk=; b=V9+9t+7zmF0CkGnjF2jjS+K30Xm1NKmWrh6Bk
	ADjxjhTx9Ix1aY7QIZhAiLw6ZNi7sgMs6lWu8Y/iMnbA17+F7tSPHOcXUFig00LE
	AUf4iG6d0KEGENe23sxz0qwzVMvmsI5VitWZgk5e3I/NWiPvKDxp8lNal+d0fsUA
	HSfL+g=
Received: from [127.0.1.1] (unknown [114.214.195.61])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgC3NTrhWxtrGhJPAQ--.1920S2;
	Fri, 11 Dec 2026 10:11:45 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Marco Giunta <marco_giunta@outlook.it>
Cc: alsa-devel@alsa-project.org, broonie@kernel.org, conor+dt@kernel.org,
 devicetree@vger.kernel.org, krzk+dt@kernel.org, lgirdwood@gmail.com,
 linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org, perex@perex.cz,
 robh@kernel.org, tiwai@suse.com
Subject: Re: [PATCH v3 2/2] ASoC: codecs: aw88461: add the Awinic AW88461
 speaker amplifier driver
Date: Fri, 11 Dec 2026 10:11:45 +0800
Message-ID: <179695510556.1881577.3724102046040951580@mail.ustc.edu.cn>
In-Reply-To: 
 <SN6PR19MB230366BD51EE222BE992EB45FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
References: <179688834419.884897.12892276800127849329@mail.ustc.edu.cn>
 <SN6PR19MB2303BE70EF56956DF8D4BC70FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
 <730ae763.93068.1a25fb7e213.Coremail.xiaqinghuan@mail.ustc.edu.cn>
 <SN6PR19MB230366BD51EE222BE992EB45FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: 3pYKCgC3NTrhWxtrGhJPAQ--.1920S2
X-Coremail-Antispam: 1UD129KBjvJXoW7WFW8CF47Kw1DurW5tF43Wrg_yoW8Jw4Dp3
	98tF9xAws09r95Zw4Yvr18X34fAr4UJFsxWrsrJ347Aa45ZayxCF4rKF4Yya4UJrsYgw4a
	kFs8KrW5GFsIqaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9qb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26F4UJVW0owA2z4x0Y4
	vEx4A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xv
	F2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r
	4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x02628vn2kIc2xK
	xwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_Gr1l42xK82IYc2Ij64vIr41l4I8I3I
	0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWU
	GVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI
	0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0
	rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r
	4UJbIYCTnIWIevJa73UjIFyTuYvjxU2IzuDUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARERB2sbNiQAUgAysE
Message-ID-Hash: 7USV3XWVALOLNC3FPYQFHS7E6DLOOFMC
X-Message-ID-Hash: 7USV3XWVALOLNC3FPYQFHS7E6DLOOFMC
X-MailFrom: xiaqinghuan@mail.ustc.edu.cn
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation;
 nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size;
 news-moderation; no-subject; digests; suspicious-header
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/7USV3XWVALOLNC3FPYQFHS7E6DLOOFMC/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

> commit 8b9cb258abf6 ("ASoC: codecs: aw88261: complete the start at trigger time")

The split there is at the PLL lock check: PWDN, the I2S/PLL setup and the boost
stay in DAPM; the lock check, AMPPD, the SYSST check and the unmute move to a
trigger-time unmute through .mute_stream.

aw88461 gets that ordering from the other side. .trigger only sets running
(aw88461.c:479) and aw88461_start() runs from the work item only when
aw88461_active() sees DAPM powered and running set (aw88461.c:274, 583), so the
lock poll at aw88461.c:296 cannot run before the trigger either. What is missing
here is only the pre-clock part left in DAPM; all of it runs in the work item,
which keeps an atomic PCM working since .trigger does no I2C.

Whether this board powers DAPM up without a trigger is not answerable from the
code, and there is no playback regression on this driver yet, only probe. I will
test that path and send the result, or an incremental patch with the same split.

Two items from your earlier mail: dvdd through devm_regulator_get_enable()
(aw88461.c:641, as aw88261), and aw88461_hw_reset() returning early when RSTN is
absent (aw88461.c:110).

This reply was drafted with an AI assistant; I checked the aw88261 split against
the v2 patch text, and the line numbers against sound/soc/codecs/aw88461.c.

