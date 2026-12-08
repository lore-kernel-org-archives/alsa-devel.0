Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D076D606A32D
	for <alsa-devel@archiver.kernel.org>; Tue,  8 Dec 2026 06:26:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=hwVKRtRx
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id DA184601E0;
	Tue,  8 Dec 2026 07:26:46 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz DA184601E0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796711216;
	bh=DYJWMo+U9n4Vk/6KaekfTwqC8MnqeHcNZhU5AtT7EfA=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=hwVKRtRx8mSQ4Fa30x/6ilTXdYNYjWkrkU1EH4e6r41c8Y5KRm/Rf91aVVK446KZo
	 YtdjyDoOSZqVVUXAxTrq0+9s8rPMP4+FZcczes5SbC68n/ze3l3SjPtLU5rCSwCf29
	 Rc+z/XE7uvmrbkQ1vBJRI3p2tuyvRJtA0gBfTTl0=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A7C61F805FE; Tue,  8 Dec 2026 07:26:23 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 2C17FF80600;
	Tue,  8 Dec 2026 07:26:23 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 7624CF80538; Tue,  8 Dec 2026 07:26:16 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796711175;
	b=dxsVECFhfqaoxOjKjhA/Qgx+UFpDtxR+p/G9z7GBweyX2tQwhSlf5ig8XRzMgcqToOL/
	 rW4Goyr+haBN65JvGRdiH1mZiSKB+5kPpXyzhvPvu18KJn1dJ4wZgp6wjGu7Qxar5zhMY
	 eCyneaHe4jNeyQjt/EGlOiGtU9XlYlmroPISbTa5Bv5OuhuKo+R8wBvxxZlZOWo0lgC3k
	 /OY+GT5saeH9NRL8GnD0keG3fmETL2K8BbDj/8Dq6fXEKQteNbmt7ljJFCcutWBqu4egL
	 ThyyMqg2YE+1gbP08wufuvzze9fSkIPhvwX1OBQntu0y0a824dho9zZKpZJ7ZYZ+Eqg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796711175;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=DYJWMo+U9n4Vk/6KaekfTwqC8MnqeHcNZhU5AtT7EfA=;
	b=AUoDVzt1TYIuo4MmhchGeSYBtcRYwxAG6KwrdikFJ2r8X+s9tvb9JyLFCaaJ3CHHC7d2
	 ZZdGyM7AeIUVYnS/YKDjVD5Nd7NJPYS8wDwkdyc0x4iMDCxfvOVbTlHktXbajO4xKJWYm
	 zPyyWYbHj2j/Sfw0BOanhNI4zpaus1mmXlORhwwprWVmq79e6CYUnJ8f9InWQGJFTIIy5
	 mCatTdAwAEgbCEJBpliHkGgpaBst/U7zky7cPvsn9cbHkIbK/T+QGtmYG1q8m66ZF3ojI
	 KQcmDAIOgzndEE5YO03msW+np7XBQu7ls5pZXYhj/a9CmRPrvvEQ6mc9O0ZyG34Y5lQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 05C84F80095
	for <alsa-devel@alsa-project.org>; Tue,  8 Dec 2026 07:26:13 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 05C84F80095
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - edited <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18ef334aaa388900-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/924@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/924@alsa-project.org>
Subject: USB-Audio: Creative: Add Sound Blaster Audigy Fx Pro profile
Date: Tue,  8 Dec 2026 07:26:16 +0100 (CET)
Message-ID-Hash: 6LKVPFPVG254PL3UVXHN3QW3OPZCEMB3
X-Message-ID-Hash: 6LKVPFPVG254PL3UVXHN3QW3OPZCEMB3
X-MailFrom: github@alsa-project.org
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/6LKVPFPVG254PL3UVXHN3QW3OPZCEMB3/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #924 was edited from galpar:

Add a UCM2 profile for the Creative Sound Blaster Audigy Fx Pro (041e:32b7):

Outputs: Rear Speakers (HiFi 2.0 / 5.1 / 7.1 on hw:X,0), Rear Headphones (HiFi 2.0 on hw:X,0), Front Panel Headphones (hw:X,1), and Optical S/PDIF (hw:X,2).
Inputs: Rear Microphone & Rear Line Input (hw:X,1), Front Panel Microphone (hw:X,0).

Integrates with the kernel mixer controls (Rear Output Mode, Rear Input Mode, Rear Mic Boost Volume).
[audigy-fx-pro-alsa-info.txt](https://github.com/user-attachments/files/36021268/audigy-fx-pro-alsa-info.txt)

Related kernel patch: https://lore.kernel.org/all/20261207-audigy-fx-pro-quirk-v1-1-ecfea023d3ac@proton.me/

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/924
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/924.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
