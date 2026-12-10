Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6799B606A31D
	for <alsa-devel@archiver.kernel.org>; Thu, 10 Dec 2026 07:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=LAb0NjAc;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=U14x/Dlp
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 8A8C660243;
	Thu, 10 Dec 2026 08:39:55 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 8A8C660243
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796888405;
	bh=0ZkNe32UzSLbXmJTNPh859T2Tf6hL9vParIwjgnhq7Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=LAb0NjAcPe7vgzOZGyavDTHPPYguvmvik7rKyOCaUDe4R6A6ZSs2PMI5N7ZeKaPLn
	 x07HymYQgXYxoOUUQwlo+Q4Pkd6VNwqGUjjNeMPhvgzoSAKQWRmcF6F9wXuRI7fszH
	 ITlVwtivXmw4LUBZJqwOdN4iF1KqUSVNF4Gsa3WM=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1BE0EF806E3; Thu, 10 Dec 2026 08:39:19 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id B0C17F806E7;
	Thu, 10 Dec 2026 08:39:19 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5BCC6F804D6; Thu, 10 Dec 2026 08:39:11 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796888347;
	b=B0deg8hr8Dzm7LouczkPLAe4zqcicZhKoNVqgKG3RxwXm2L0iMtaqGTDDRXrQDZXPd/o
	 8z12fVJZ8mSlO4s2UD9/1Yl336cHUAguq6WSRur2OMaW0jI+w1tU7WgxOtIGMcAKO3x/z
	 ie8AryvK1fqLEP6gozX9O6XfoA//OLEcALKAMFBg3VWsqSCtuWFTb4lyOjdceI2hWIOGG
	 JWVqqvxqy7O5/BYDvHj3ghOY9D0bGqGgNe1hjZJz9CGWduT+bSyiiUtjs/9LVPCyr/iaP
	 4kquxO2XCslheeZuxS3z0K08DRPGk5AxTN35kNnMv+xfwBoToxagCXJ42heyOh2C2VA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796888347;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=0ZkNe32UzSLbXmJTNPh859T2Tf6hL9vParIwjgnhq7Y=;
	b=Zlx2WaMPBg1NXKYSdQkcbIJo9VpSJUUtA9/s8uGd51mSHeyKQRvYADXOoe/h/w4v2hex
	 zQaJUxGSG0LQ2X7ak7v8VkQPXqvS5JTJgnaUP/hs2F2TfY279HeBoL+L+ZSASo88D52as
	 2k5qo4VrTJqSxlvmIKFu79hLZSKAp/OrTmwsyczQJxdKRsqEBd/Is6QVYBVCH5QGkJwYL
	 SxxF7hOawTAX/Gb31iqoFCJnDLPlb6Njox9tRCB64aBwqlKta3vmCHAVQb+1b2DnyV4OG
	 CvpSSJCWQfJ0PB0i2vAqbNze8XGyJ4sfDJ909MYF+sYDpFCDlbSGWa7NJDj4T1EVr8Q==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn
 header.a=rsa-sha256 header.s=dkim header.b="U14x/Dlp";
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by alsa1.perex.cz (Postfix) with ESMTP id 38D83F8026A
	for <alsa-devel@alsa-project.org>; Thu, 10 Dec 2026 08:39:02 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 38D83F8026A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn
 header.a=rsa-sha256 header.s=dkim header.b=U14x/Dlp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=0ZkNe32UzSLbXmJTNPh85
	9T2Tf6hL9vParIwjgnhq7Y=; b=U14x/DlpKx4S8NMNurEblipaMC5+RpD90BWDZ
	aZdftdfca101Kim12h5xIcJLYVWMlUGXfm7/HVPwjH6ihvLvmcomXOjQynkUhPeV
	GO2xqTI9Dk7oRYiGSP+80pIrxYnLzdlmz77atjvwL23yvXJ5thfbJaQ/aZXjLK53
	jOi/Tc=
Received: from [127.0.1.1] (unknown [114.214.183.134])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgBX2j4TVxprWbtJAQ--.651S2;
	Thu, 10 Dec 2026 15:38:59 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Marco Giunta <marco_giunta@outlook.it>
Cc: alsa-devel@alsa-project.org, broonie@kernel.org, conor+dt@kernel.org,
 devicetree@vger.kernel.org, krzk+dt@kernel.org, lgirdwood@gmail.com,
 linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org, perex@perex.cz,
 robh@kernel.org, tiwai@suse.com
Subject: 
 Re: [PATCH v3 1/2] ASoC: dt-bindings: awinic,aw88395: add the AW88461 variant
Date: Thu, 10 Dec 2026 15:38:58 +0800
Message-ID: <179688833891.884747.3640909126048405176@mail.ustc.edu.cn>
In-Reply-To: 
 <SN6PR19MB2303D97C08A4E455D5312E8FFC552@SN6PR19MB2303.namprd19.prod.outlook.com>
References: <20261201060310.2982169-2-xiaqinghuan@mail.ustc.edu.cn>
 <SN6PR19MB2303D97C08A4E455D5312E8FFC552@SN6PR19MB2303.namprd19.prod.outlook.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: 3pYKCgBX2j4TVxprWbtJAQ--.651S2
X-Coremail-Antispam: 1UD129KBjvdXoWruF1fXF1xtw48GryDWFy3Jwb_yoWxKrc_A3
	y8C348uw48XrZaqF13tw4xua9xKryUurykJ340qr4akry8XayDGrykGryDZFyfAw4jqryD
	C345tw48urW7CjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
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
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARERB2sZ5KQIhAAjsb
Message-ID-Hash: OBZGVALUL267TO5MHN2KXQOWFXLDNYSS
X-Message-ID-Hash: OBZGVALUL267TO5MHN2KXQOWFXLDNYSS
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/OBZGVALUL267TO5MHN2KXQOWFXLDNYSS/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

*** AI-assistance disclosure ***
This reply was prepared with an LLM coding assistant; I reviewed every line and
checked every claim against the tree, and the decisions and any errors are mine.

Agreed on all four - the patch was more than the compatible line needed.
reset-gpios and firmware-name are optional again (the driver parks the
amplifier without RSTN, since the SYSST fault bits are sticky, and falls back
to "aw88461_acf.bin" like AW88261), awinic,sync-flag is no longer rejected
because it describes the driver and not the part, and the dvdd-supply branch
allows the supply for the AW88461, which the driver now enables with
devm_regulator_get_enable_optional().

---
Regards,
Qianhui Xu

