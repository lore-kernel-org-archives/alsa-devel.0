Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03808606A31D
	for <alsa-devel@archiver.kernel.org>; Thu, 10 Dec 2026 07:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=WdTnSRCH;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=JwataPKu
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 0A3B560229;
	Thu, 10 Dec 2026 08:39:43 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 0A3B560229
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796888393;
	bh=+jCGXuW21a7nxzK1t3t6BmR7tmGQGbkpcbNdLYqCgEg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=WdTnSRCH8gC1CzJln2YOoGV5WwX/+/HjIsV/tD1gB0QfBEBD1xQssm72GrFZcTaTq
	 9XIIM4Dd7SEUxmcrIBmhoI0o57vv2t6vM+jx/rOsvc3IbwGw94wogZvYS14vZw5h8O
	 IsFL6TEYHmh+VPyyHRp1BepVclQ7XD5E/TD4W+gM=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id BE58BF806C2; Thu, 10 Dec 2026 08:39:17 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 4BA38F806C2;
	Thu, 10 Dec 2026 08:39:17 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 814E9F80525; Thu, 10 Dec 2026 08:39:10 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796888346;
	b=dx8kfZbqY8lFzWpVJuXk8alDjDelgKHkT/qND5RIthpBG86SQF4hVv4A7+tr+TEUXdqK
	 PNmNsN/v90BuZnk3BPdA+AVyYA7emhobT6nZniy7vGEfC/WdbIFiST1tIyjEL9isrFzNt
	 bSMNBqQ8Afe7cVJiTjwbXWhawjgnxo41SAG3vG1fBOWUElyYC0SiFf/Iyq3O2eGIfYLRF
	 o13Npj/beylUyCuumPrXYUBjqJn/fDrMMvxHV2RxkjZM7SUb64NqvFvuAeTBOwbws8DA7
	 SwN4hc72Y9UcEzl7ZSlZuJrYx8R7ei16x5CEYtsAw2kEv8Nc0gUrh2SBnDeOSMbtLwg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796888346;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=+jCGXuW21a7nxzK1t3t6BmR7tmGQGbkpcbNdLYqCgEg=;
	b=nSPsZOK8XwSmTQT8v8Z5bixEJ8xVXpMTXCJQbx51w4JzxAoEAdOXFzsKl3Kc4Kem9Avv
	 irAwkRGaSMAbMo1C52ErHxAeEU875s792B9g2cBqv/cWpe2aVIbiLcaYIxbEL/ZHSE8lN
	 gIKPWm3pGiYAFluGAiT2RTtwvWdfqzF8/JhjN1O94FuZkDkC3Jjr8iRmam5DdF9RA0VVD
	 bbal0HG0hgnKOIfGXzgi3j3kAflYL/keh2zgpLA4t4UqePA6oWtbWj2InPJSGAaSUHZnq
	 gBUa93TCnF61JKqL6h+rL9MT8y5H2GMlw2TsM4Tkdxk3HHsf3jOCPM0kPJMiqn0b6MA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn
 header.a=rsa-sha256 header.s=dkim header.b=JwataPKu;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by alsa1.perex.cz (Postfix) with ESMTP id D3BC5F8025F
	for <alsa-devel@alsa-project.org>; Thu, 10 Dec 2026 08:39:01 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz D3BC5F8025F
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn
 header.a=rsa-sha256 header.s=dkim header.b=JwataPKu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=uipQDP8omIAI9OG1BMzGa
	TsTF+N0ROfFkFhHSXTGSYI=; b=JwataPKuZZgiDUcLIoe3s16UOcN1lTy9qmMTa
	xYDmkVbX8TSTtQ715Qb4n9QacnRPnwXmnqZ3Lvau+2iOBPL0swbBY6WWaGvBvFAY
	VCTqhuAghR7O8C2v2cVCXmhkMmTnSaWe+fjivLJcEW7FQE3HoG2tB5BlTogPCNh+
	6IMo0w=
Received: from [127.0.1.1] (unknown [114.214.183.134])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgA3uz8NVxprHLtJAQ--.3711S2;
	Thu, 10 Dec 2026 15:38:53 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Marco Giunta <marco_giunta@outlook.it>
Cc: alsa-devel@alsa-project.org, broonie@kernel.org, conor+dt@kernel.org,
 devicetree@vger.kernel.org, krzk+dt@kernel.org, lgirdwood@gmail.com,
 linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org, perex@perex.cz,
 robh@kernel.org, tiwai@suse.com
Subject: 
 Re: [PATCH v3 0/2] ASoC: aw88461: add the Awinic AW88461 speaker amplifier
Date: Thu, 10 Dec 2026 15:38:53 +0800
Message-ID: <179688833352.884616.17789967785359407865@mail.ustc.edu.cn>
In-Reply-To: 
 <SN6PR19MB23034C28CA28448103776330FC552@SN6PR19MB2303.namprd19.prod.outlook.com>
References: <20261201060310.2982169-1-xiaqinghuan@mail.ustc.edu.cn>
 <SN6PR19MB23034C28CA28448103776330FC552@SN6PR19MB2303.namprd19.prod.outlook.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: 3pYKCgA3uz8NVxprHLtJAQ--.3711S2
X-Coremail-Antispam: 1UD129KBjvdXoWruF1fXF1xtw48GryDWFy3Jwb_yoW3Krb_u3
	ykCr109w1qvrWIq3s8WrsFvrsIgrWUXa4rAr98WrsI9ryUXFWDXF95tr9YvFn7Wws8JFnY
	93Wktw1ruw1j9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbsxYjsxI4VWxJwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JF0_Jw1lYx0Ex4A2jsIE14v26r1j6r4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY
	1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8Jw
	C20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAF
	wI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjx
	v20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2
	jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0x
	ZFpf9x07jbVyxUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARERB2sZ5KQIhAAisa
Message-ID-Hash: PESOAMFEPO4D3F4JDXTFINKWZTM4K3A6
X-Message-ID-Hash: PESOAMFEPO4D3F4JDXTFINKWZTM4K3A6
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/PESOAMFEPO4D3F4JDXTFINKWZTM4K3A6/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

*** AI-assistance disclosure ***
This reply was prepared with an LLM coding assistant; I reviewed every line and
checked every claim against the tree, and the decisions and any errors are mine.

Mark applied the series already, so these are increments on top, not a v4.
Both bugs are fixed first: I2SEN is SYSCTRL bit 6 (bit 3 of I2SCTRL1 is I2SSR's
48 kHz code, hence the coincidence), and hw_params()/recover() no longer write
GENMASK(9, 0) of I2SCTRL1.
The rest is binding fixes, the mixer ABI, readability, and the two items that
need hardware time - details in the replies to the other two mails.  Full
rates/formats/TDM, CCO_MUX and profile controls follow as one series on top.
You are right about the cadence: nothing is resent on sashiko feedback alone from
now on; the next version waits for a human.

---
Regards,
Qianhui Xu

