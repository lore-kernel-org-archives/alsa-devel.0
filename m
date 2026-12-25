Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EEB4606A31A
	for <alsa-devel@archiver.kernel.org>; Fri, 25 Dec 2026 11:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=hv331XDC
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id EE3BB601C7;
	Fri, 25 Dec 2026 12:21:27 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz EE3BB601C7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798197698;
	bh=rXGfgxM8g+krgenMAd+zZUNYYEA8jPBz6NZUqgwvodU=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=hv331XDCla+rOvOPu1wnVAfVz57PCD1Jt4ggaCrn3VNhLXUikfrRsgEKO5/IC6SX9
	 mDQffoOGQtiNESJnS+rgY5N3Zn7rZpE+Noob10dRGBd8CmAQVo82a9NAd4mxEXA7Cf
	 olJpPFHE2zfZn6/76T776bNE46JglPPBnTvMCYPw=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id EEBF6F80602; Fri, 25 Dec 2026 12:21:02 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id ABADEF80604;
	Fri, 25 Dec 2026 12:21:02 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 3BDD7F80568; Fri, 25 Dec 2026 12:20:57 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798197656;
	b=Fru+8a6FhK9NKZewU1BMdWCfsZgHBKQqutOukLuwExBX3V1beyfZsvX3uwfCbH7jZWf6
	 YYOOpzmlscvRFu4VoxzJF/SCg096WjIOt3S+lO8CjJXrdiTZPJkM6z897X20bC6ILuH8S
	 PLQgnyYjLjEPO4IOwY7XVa97Kr7bC1G5DMZ9/Qjo4SEwrBjbT1qkQ7QnJqGULt3YtWmj4
	 mJMmR65X/RpD4nLmgE2tbCuzS1pDA9tVN0vA+1d6D0hxcipaGX6l9ZXUo8G3O18b0ZOz1
	 VvNS7ck/i3/xYuNfmM4lndUw/NoQg8cOVBnLGln8RTohHqA8uVUg4NLyiDdtl0nsO3g==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798197656;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=rXGfgxM8g+krgenMAd+zZUNYYEA8jPBz6NZUqgwvodU=;
	b=rLgvJn+Evm5FofzYzAwpKL/5nI1cvvuhjapYRmvx2LEmZGPN5Xz091hnHEnk/rf84QIX
	 7Qly+PqLZhUNhvmgIdgczEe9510oTHjc289xY446qdNXYtf5R8OWy2vOUPceUhJwX3ILY
	 qz3esnfUHDlYkq/MUfcyKIZ48vet65/QTtV26Ir999XmSysxlq5Q6Nz60G5LXJW0CH+Y1
	 jDBUVnSYdR/2FDEX3Rk5+mUNOR639pjE/r+yxOa04jWb0n+CrJgj/8Mq/4L4p/mtdBQzN
	 uprrnjnOcg9jab36Lcuir7m5gogKy7CfhNFPbYfeg0BWp8pn2SI5yFZksUpgxOyduOg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id AAE01F800D2
	for <alsa-devel@alsa-project.org>; Fri, 25 Dec 2026 12:20:55 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz AAE01F800D2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f47b3d7a4d3500-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/974@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/974@alsa-project.org>
Subject: ucm2: Qualcomm: sm8550: Add Samsung Galaxy Tab S9
Date: Fri, 25 Dec 2026 12:20:57 +0100 (CET)
Message-ID-Hash: H3ATVRY63PFHYMT2WYO7ATPCOHNXTQNZ
X-Message-ID-Hash: H3ATVRY63PFHYMT2WYO7ATPCOHNXTQNZ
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/H3ATVRY63PFHYMT2WYO7ATPCOHNXTQNZ/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #974 was opened from nacht-de:

Tested on the tablet with PipeWire 1.6.12. The alsa-info output is attached.

The topology is in linux-msm/audioreach-topology#100. The device tree patches for the microphones are still under review on the mailing list.

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/974
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/974.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
