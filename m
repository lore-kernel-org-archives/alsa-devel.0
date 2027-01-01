Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FBA3606A699
	for <alsa-devel@archiver.kernel.org>; Fri,  1 Jan 2027 18:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=b6NOZrFm
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id ECD8D6020A;
	Fri,  1 Jan 2027 19:17:57 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz ECD8D6020A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798827483;
	bh=UW2pNhvug61A1hmgmEJ47lTP/ozPD23oTFofpCpv8fQ=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=b6NOZrFmvkkNaSB3nYeylgvFSqXiBg72oN6RoOv/p3kv70C9nuB8imV3ow2efrkcl
	 2bcda2tLHcS3Q7xutiZW8XQc19ZSxHgKNPFXQBi54OrTtBmq2YCitAqumAxBocNdzy
	 A0GztWUJO+umn/iG5iHLtexcVoNRBxr3spM2B2zA=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 0DFA0F80608; Fri,  1 Jan 2027 19:17:33 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id B09B6F805F9;
	Fri,  1 Jan 2027 19:17:33 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2D00DF804D6; Fri,  1 Jan 2027 19:17:29 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798827445;
	b=ZZ5VGB0wS5tcXk3lsO0fQ2B/WeZyFsQD62Ag+Zqj5/l51YEEHQ+cxuXzmaW6Tl1yv5eD
	 F5cTrupiB4AvX426psMt3C8K95SOaEhv45nzdcdsjt6FHF5KHnsa3qyFWKR9zYVqFR5wb
	 vaN/Li6sjjKo0ki08M9As/vu8Jn/6KlyLmQ1MPkhU367/VprFdUUoblkFWpFjV40wteQf
	 d+wDl2OM0Z8zG3JCLRKjC7JTjpLDrhAliqN094JUEJThXBfcTKxrQQDqKSC950M41SRSp
	 5W64KQ6Ob2EkCEUfJOjH1Z7CUt1q9ZMDbjlKQplvQFkB54i9jrCHg5c+5X2rRgx9aGg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798827445;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=UW2pNhvug61A1hmgmEJ47lTP/ozPD23oTFofpCpv8fQ=;
	b=EWPomCBx1qmCPpscyhxzTWI6QtiYKFJ7Y0580fw8jQMz9QqSF/hKcyCTnczTsvkd6k7s
	 NbYyyNPrscURXk8Z5G5n7Csc8L9o5EeCTkW2eVW7+uSofULYnua52MpncGqa5t/MNVYKT
	 iuytcDpTqt17dZWGTn+6R5AGr2iluIK9WTNvIEjzMdJfR96ItAovZl622RoPHlhdR5tYM
	 GerA6xutMn5F0dBMqoG2M1c+NgpaFBgSHoaF5qGQLRORoXf6G/HTXjOkin+RkGeQFFt0K
	 kJkylW1eBemViKSXIyVEE5fJANG53oS/Uj1jwHmNPzoYodmnNsp1hzmf3+j1OPG+vtw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id EFB04F8025A
	for <alsa-devel@alsa-project.org>; Fri,  1 Jan 2027 19:17:23 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz EFB04F8025A
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - edited <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f6b80777866600-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/978@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/978@alsa-project.org>
Subject: ucm2: Qualcomm: x1e80100: IdeaPad Slim 3 15Q8X10: add headset and DP
 outputs
Date: Fri,  1 Jan 2027 19:17:29 +0100 (CET)
Message-ID-Hash: CONSAIRJ2M3UGME2IKWWWMJA7AU6ACAR
X-Message-ID-Hash: CONSAIRJ2M3UGME2IKWWWMJA7AU6ACAR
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/CONSAIRJ2M3UGME2IKWWWMJA7AU6ACAR/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #978 was edited from jglathe:

Add UCM for the Lenovo IdeaPad Slim 3 15Q8X10 (X1P42100/X1-26-100):
- 2x WSA884x speakers (MultiMedia2, hw:X,1)
- WCD938x headphones (MultiMedia1, hw:X,0) and headset mic (MultiMedia3, hw:X,2)
- 2x internal DMICs (MultiMedia4, hw:X,3)
- DP0 / USB-C alt mode (MultiMedia5, hw:X,4) and DP2 / HDMI via PS185HDM (MultiMedia7, hw:X,6) on dedicated streams

Requires topology X1E80100-LENOVO-Ideapad-3-tplg.bin.

The IdeaPad Slim 5 regex also matched this machine (case-insensitive match on the '5' in 15Q8X10), narrow it.

Based on the work of Matheus Polkorny (alsa-ucm-conf PR #879).

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/978
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/978.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
