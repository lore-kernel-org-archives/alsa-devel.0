Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9256F606A31C
	for <alsa-devel@archiver.kernel.org>; Mon, 30 Nov 2026 16:07:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=pCV+9pzj
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 92E15601D8;
	Mon, 30 Nov 2026 17:06:55 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 92E15601D8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796054825;
	bh=fdVZRJSudgwnYSrufgEe6DbUeVMCS9VqbjLOUMsIcmI=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=pCV+9pzjlTZqjv2pFyo16m8vIS58I10BP6DsbRRCQUgTOrhTeyimW4IL4FW8mfDF6
	 ApFmHLRDgjok/YKC5OiQw1CJaEmy0wXZwL4sRDxQ+PaLHvSyEvKDydgdg8Q8fRP+C8
	 OwuWqlB77G/tJ0cpkFhDBm6fA7dgcwUj+0hwA6WU=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 7E831F80603; Mon, 30 Nov 2026 17:06:32 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 8009EF80525;
	Mon, 30 Nov 2026 17:06:31 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 75C63F8025F; Mon, 30 Nov 2026 17:06:24 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796054783;
	b=sE0sj95YBgQhmC8uuRYkV3ZCF0rxkJDYZ40wAsvpkiPrvYhrvfFLMTw038A/ecQbC9nU
	 qTOz75zYsdpWTOXpuPSPxX17kwSKJd/ODLXSjZxHbfvY1+VWa7piI9w0nAN0zswJjhjYH
	 gFKfzgnjTudOMCRtZopgivPEJSrkBlcqnyB7OG5UwMub65B76Y/rNyI9PRoKZY4+/PviA
	 HW/pPdUw0Xp7LXuSpuSUQQqiW9rt1tzagwdqCuusdZYdy3cnqvU0PSOkz0K+Eas/6DR0Q
	 hNiUMoIPeRsyLXeQEzXKE1RLlL4W6vtjF91ePIlloYixICqp8Q+AgN9YZKNkPVUBIAA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796054783;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=fdVZRJSudgwnYSrufgEe6DbUeVMCS9VqbjLOUMsIcmI=;
	b=rqs8suZcxfM63hhbJsPuancxAyc/Nmht1kXepicChczPBsTHzpEF9e4gfF9L7/GxaKSg
	 C0MNMil9Di0YklgJfmoOx0BcmpUy8GnJAC08PL5AYS0qi28oLW2oj3+q00rD6SXfJafGv
	 6Vh1f+ft5g4uEN0gH1s67wCq+5q2JgHv5kkfX066J6MTEROyAp/aqu8xHwP8cYDIS7AhN
	 zORHtHpe56IPK1XS/wveKTHoU/ybZJDBGEX/BsMfbs1gGn6yiMRdInyPoeo/FQYkLt8UI
	 4i0S6w2BdWg9/PUHHcqLdBEfw7ELfrlA4zWdli6jZe/oHKTSIlhjw5gOY0Wr0A4iTlg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 75CF9F80152
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 17:06:18 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 75CF9F80152
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - edited <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18ecde4e10440100-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-lib/pr/494@alsa-project.org>
References: <alsa-project/alsa-lib/pr/494@alsa-project.org>
Subject: control: ucm: add ioctl to retrieve full card components
Date: Mon, 30 Nov 2026 17:06:24 +0100 (CET)
Message-ID-Hash: OWANLRN2OEO77GMH2UYF7BCBMW3LYLP2
X-Message-ID-Hash: OWANLRN2OEO77GMH2UYF7BCBMW3LYLP2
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/OWANLRN2OEO77GMH2UYF7BCBMW3LYLP2/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-lib pull request #494 was edited from mstrozek:

The fixed-size components field in SNDRV_CTL_IOCTL_CARD_INFO can be too small on systems with many audio devices. The kernel [1] will provide a new ioctl to read the full string while truncating the original in card_info if it grows too big. Make sure alsa-lib can read the full string if the original is truncated.

[1] https://lore.kernel.org/all/20260303145815.9930-1-mstrozek@opensource.cirrus.com/

Signed-off-by: Maciej Strozek <mstrozek@opensource.cirrus.com>

Request URL   : https://github.com/alsa-project/alsa-lib/pull/494
Patch URL     : https://github.com/alsa-project/alsa-lib/pull/494.patch
Repository URL: https://github.com/alsa-project/alsa-lib
