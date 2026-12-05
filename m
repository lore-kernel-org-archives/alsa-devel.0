Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE35606A31F
	for <alsa-devel@archiver.kernel.org>; Sat,  5 Dec 2026 22:10:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=WGyLxhDY
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 569F46033F;
	Sat,  5 Dec 2026 23:09:49 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 569F46033F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796508599;
	bh=uUZMFHwoYoBOJyJ1oPDKQI2Bkz9nzSVLlP/TWXSF9ps=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=WGyLxhDYjvIsKs5ZViDSgs2XdO4SmAQy6rlFp7r91GgMysYMb1CM4XWqHjlZjFkKC
	 rwupqBvMECUO9RK5yB3hU0cKwnt0bXsHbxFIOuXzLrOJto4v1HDJuXIcQPgBTeSmkw
	 M6bXr/D3BgRITLoG3ufgeAylrz2J/ouZBFHJDFDM=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8E105F805FB; Sat,  5 Dec 2026 23:09:26 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 1C106F805EE;
	Sat,  5 Dec 2026 23:09:26 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5FA0EF80568; Sat,  5 Dec 2026 23:09:20 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796508559;
	b=c9hCpLIIh4SofqLRlufCsDgFPDOW8ONGxZLV/hbZsLQqxnMeMRj9lJj+oyvCdHw4gC8P
	 JZ0NUV6g0IcPyxb7uYeGKqAhXI+b6k/Qxc4mIJNZ2HD6AZ7FDDskcGFvgrLPZeApxQuV6
	 lDGVUdDaDN454DKpYEG8TMvsSNoneDTyxbtCZa0hfuvJJIO5Vn8lvTx60i8I0lPsfgdkm
	 GX2z7OVazy3x7HuE7pRHiZ5B2xJMVM3Gr+yXdDq3sx5HTc24KRAwCR4uuj1l/LjgupogD
	 mU2SErDa/nnOOBrC9FcaM/qNPw8OWFkxQ9W3jRCK4d67g/G89iEFpx4AtFQwMAlOKBg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796508559;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=uUZMFHwoYoBOJyJ1oPDKQI2Bkz9nzSVLlP/TWXSF9ps=;
	b=c9uRbRFarenNY2HB4KULrDVizbfwMZz1KgOvyfyqVgo0cnuE/e6XzEtcgZ7R3cL/JI5C
	 a6e0l4mpJUPDTPEfHvnMH6fn676PDElaA83H4yVMrGGtfOTptQ5rBP6U2OVQEhFpz/X7D
	 EeE0hGUH4hDOI3b27WnwRGp1i2hf2Emt4HlcAjImWis6oTNBcOhRhDvyif04sLiIN0Ban
	 8Cj2/6TytO0hpwE0vjD1WcZgFQlrV4sbrQpcjc6bUOVPc8QQVy4I8K2uBtUJbJY6WjbJS
	 1uudomebckYbLOAFtmDVuaVD+QsQ001eYJ+XLmVRnJ4xcYO2KihbMxWm5Mi8SPTpe0Q==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id C9005F800B5
	for <alsa-devel@alsa-project.org>; Sat,  5 Dec 2026 23:09:18 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz C9005F800B5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18ee7b03e2949d00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/943@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/943@alsa-project.org>
Subject: USB-Audio: Add Astro Gaming A50 Gen4 profile (9886:002c)
Date: Sat,  5 Dec 2026 23:09:20 +0100 (CET)
Message-ID-Hash: VR5YR6ZPWDP6BH3OXLI5W4AZL7C4OJXR
X-Message-ID-Hash: VR5YR6ZPWDP6BH3OXLI5W4AZL7C4OJXR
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/VR5YR6ZPWDP6BH3OXLI5W4AZL7C4OJXR/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #943 was opened from SyberHexen:

The Astro A50 Gen4 base station (9886:002c) has two USB audio outputs, game (device 1) and chat (device 0), and a mono 16 kHz microphone on the chat device, the same layout as the Sony INZONE H9/H7. With the generic PipeWire profile both outputs share one port, so desktop sound menus (GNOME, Cinnamon) show only one of them.

The profile follows the INZONE one: "Headset" (Chat) with the microphone and "Headphones" (Game). Tested with PipeWire 1.6.12 on a Gen4: two separate outputs, the base's game/voice balance knob maps to the right one, and the microphone works. The Gen5 (046d:0b1c) is not covered; I can't test it.

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/943
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/943.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
