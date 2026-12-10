Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB1A606A31A
	for <alsa-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:23:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=TbpAe//g
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id A87A060248;
	Thu, 10 Dec 2026 13:23:11 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz A87A060248
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796905401;
	bh=H7GP+2cVHxbn8lD1i5Maf6Oez+bZYwcVgmAH14ITBik=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=TbpAe//ghifGLVeslVY5nIOSlfDYqzAIHj6dg/H/TnFGqZQgMxm+WBBRomRSI7WUR
	 BGl9lC5l/KjyaPBZJK4g9+6QN9AJfHU4kK0+17/lPENApRhtha7ChIzUTIC3lFZZnl
	 YV1NFMn+pVED57eLPVHZtkUgBDWkTZm2SUDXtk6U=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id AB3B6F806C6; Thu, 10 Dec 2026 13:22:46 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 611F0F806C4;
	Thu, 10 Dec 2026 13:22:46 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 6FAABF804D6; Thu, 10 Dec 2026 13:22:40 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796905360;
	b=TfyVH3viVEd4dxsHe+BDTrUJ6sa4TuK8LYfx1PQQnuvSfUAx1A0E2xjTomEPz0K7qpMH
	 WKqArRi0XdecvS+uVT0PvIpoemqrh/Dez4ZNmhiL1L2qK6IYXXIUoKKybIuX0s9LB0CtP
	 EtVUPTkuUvl3Wqi4rCj9Xhn4savm6kAqYhBdyCNZFtvV6j5TX7mheeinI0bvZrprFyiju
	 xGnDCvmT0pfnoljBH9Q/sDvfnYmJJtmDwOa7+q7GRMPlHecmmS+3HLs9q3fOcGnQDZ/6e
	 Bq16NjCtpJJBeIARZSX9EjucbzNwVD4m8RWCM8PBuqEjss18p/CK2O+gqFyfuGyPKoQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796905360;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=H7GP+2cVHxbn8lD1i5Maf6Oez+bZYwcVgmAH14ITBik=;
	b=mUG+j5XYU5uL+1UxIq5HBPfgFQntriT2+8+qQuXhICIL5ZJ0Wf04IxmA+RviVU3siykD
	 5XBUXbd+6N1MWfmrOS67k6mxbnLS9WshjMRvXtk6o5q65YqWcVG7tW8iGXkkGAySzwpjX
	 +RIX8CpOFee5/6w3VumOI16jZpIuL3qKLZI1/DLRorjbMwEHSp2vbAy35s3EjVuAXeWLY
	 LFJcjoqnpRZZLnoELQJ33YuJ06OaUr20pdlwI8bhcbIZ2lVeYpyLfYLY/tjD/orPsVHqd
	 KkNjAo2Xi4IY/lXVwD4YItjJV2zUu5DmQt9cdbTv7yW8n86swUKwlpqeWpm5BSOpSSQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id E025FF8025F
	for <alsa-devel@alsa-project.org>; Thu, 10 Dec 2026 13:22:38 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz E025FF8025F
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - edited <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18efe3e736b11b00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/927@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/927@alsa-project.org>
Subject: ucm2: Qualcomm: nord: Add NORD RIDE and RRD HiFi conf
Date: Thu, 10 Dec 2026 13:22:40 +0100 (CET)
Message-ID-Hash: CCOVLZEQDWIGNZ6ZVSTEGDRSS4SBWW2U
X-Message-ID-Hash: CCOVLZEQDWIGNZ6ZVSTEGDRSS4SBWW2U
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/CCOVLZEQDWIGNZ6ZVSTEGDRSS4SBWW2U/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #927 was edited from mohsRafi:

Add UCM2 configs for the NORD RIDE and RRD boards.

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/927
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/927.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
