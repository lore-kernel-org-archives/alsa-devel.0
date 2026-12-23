Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF5E606A31A
	for <alsa-devel@archiver.kernel.org>; Wed, 23 Dec 2026 19:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=PEQx7qGR
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 89986601FE;
	Wed, 23 Dec 2026 20:55:54 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 89986601FE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798055764;
	bh=mpb/XCbXg9pe1Z/yVMzHISncZZfaL+QOrX3qRFDdakk=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=PEQx7qGR/0iPkZ1ezgMcVJz+g7+uPzVeFdVXloinjRdhnxpDCvJYTuHtpNkbDPMQp
	 tbhVI4RWwxnL++WBIqaGMdIP04nf6LBWlM7JW5wHEd8WQDw3SZWT47AcS4TAWuTjIx
	 TFoeskbshx1x3doDoSnMbb8Uj2R+CvedLflchaX8=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 7D72AF80624; Wed, 23 Dec 2026 20:55:28 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 28EAEF80620;
	Wed, 23 Dec 2026 20:55:28 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id F212DF80549; Wed, 23 Dec 2026 20:55:23 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798055723;
	b=ZepJ33ZcrPrAgXLOF8kxsYtEuJSCYSRJFUMLhLccvC+3myVuGGGDTGcvf62QDZjvlPSK
	 9SKcrfrOQ2qwaF2K3RLnu2XmCx1pJujr3mzEmB5FPRB0CPPCP3C7jYAzTgdYKSK3hqOuR
	 +VnN9lAshguTbjp7hQFpenypcWxd4nkIt8MmTbpT9PfCpSVyGiF/3pU521kCAHijrmFTb
	 nI5CgDpqy1LDIxF4xlfjaDMkIrEHMRW1PqpYu6QAKrpZs+uz76FUOjlkl7EmfiQmKap3m
	 yctH08F+htrw1O9XFjwJFoLY0gX6tp0cCAhkG+IrDBaN1pN2UD2Qa/eDPhgG/R2hDeA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798055723;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=mpb/XCbXg9pe1Z/yVMzHISncZZfaL+QOrX3qRFDdakk=;
	b=QyRnKn7r8/QHAjw8o/yabuvmvSYxSsAZnBjTvZ06V2A/6gLXWUQOjuAOdPYUyAf+r7Gy
	 /sObx3+PMury0SCo7rG+nlRLVVXyQVUSFwV2LGo1X5f8QdztIeA8+eTGdJPjTiciXt3Kn
	 loLwx5QwQtZwcuWsBRJLiCUeL+kMkk8Ii7ZewlEfT7gDPljieE5qzJcXmZUqynzndGzie
	 I27Zabdn/2umO/iNz5eAdoJ3hUlmesdzley4b7SdD3x+v0Ab5vbgTWo7O/AMrJmPYH0sU
	 anRbv5Ql2JY6Js0ou4OElNWF1E6TNYK4eZejyAFzsIdV1mm4WKieX5B6YlZhETzNPgg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 6135AF801F5
	for <alsa-devel@alsa-project.org>; Wed, 23 Dec 2026 20:55:21 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 6135AF801F5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - edited <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f3fa270f626e00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-lib/pr/554@alsa-project.org>
References: <alsa-project/alsa-lib/pr/554@alsa-project.org>
Subject: conf: USB-Audio: Add Framework Audio Expansion Card to the IEC958
 blacklist
Date: Wed, 23 Dec 2026 20:55:23 +0100 (CET)
Message-ID-Hash: 24KN54K6BELG42QZ3YT6MRQZ37U5QKJX
X-Message-ID-Hash: 24KN54K6BELG42QZ3YT6MRQZ37U5QKJX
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/24KN54K6BELG42QZ3YT6MRQZ37U5QKJX/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-lib pull request #554 was edited from LOLCATATONIA:

The Framework Audio Expansion Card (32ac:0010) has a 3.5mm jack and no
S/PDIF | IEC958 connector; its only output terminal is of type
Headphones (0x0302). PipeWire offers "Digital Stereo (IEC958)" and
"Digital Surround 5.1 (IEC958/AC3)" profiles for it, which open the
same PCM device as the analog output. Add it to the blacklist to
prevent it being opened.

Tested with PipeWire's spa-acp-tool: with this entry the two profiles
are no longer listed. The iec958 and a52 PCMs fail to open on the card
and front still opens.

Request URL   : https://github.com/alsa-project/alsa-lib/pull/554
Patch URL     : https://github.com/alsa-project/alsa-lib/pull/554.patch
Repository URL: https://github.com/alsa-project/alsa-lib
