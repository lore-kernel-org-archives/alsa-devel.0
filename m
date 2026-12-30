Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B43C1606A684
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=Z/tHL+2V;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IVslQXFL
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 2005060222;
	Wed, 30 Dec 2026 17:43:10 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 2005060222
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648995;
	bh=AMXtJwlY/KzVfsSY8n3H8+vIwuJe697XfInh0ZLCx5c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=Z/tHL+2Vk0vA12FkyBT9mbdNvWEHr++E9LbIBjXneAuYC4fkJsCYd9QzAjry8W+1i
	 wtUGbf+WWTxBCeezLtsr0pykBDhzjMyIWeTlMNFWxeCO7C1wpqUmbmOiAHf5Ihw03A
	 nHF7XJQkCT5XCxaKg6BM3W/7OOVJp/cFFkpCf/7o=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 3F446F89990; Wed, 30 Dec 2026 17:33:33 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id E9225F89989;
	Wed, 30 Dec 2026 17:33:32 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8CC99F80588; Wed, 30 Dec 2026 10:14:03 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798622042;
	b=hVNng+PA/6oPJwazYc6eiUtzaeyCL84GFMzuRExPTlmVBWE3xsgvL+KTxoGsRqPZ4SNc
	 VK76+yXznveOmz3gqZxbCHYrwiSayl4Vam/KbOkJWsA7/qhwawzQhAC4Fp27v3YLa3apS
	 zRe48EV1U+X8VbWcc8zWIuygwUOZ+lPZzV7B5mKKRLv2EylQOdxZ4MoUDNrj3M5NuK610
	 doDA3kvWAHlfFxWv/1ov3ntzpA824tYG2Qa6YtJonMjer0JPvMBc0/MBGasvD2HaUmojR
	 4bVM3vE/Fj5UfUt/XBs1cvu7vckXeB06cHbAoVouzl1Rc5AR+Ap9V5Hvi82CsDcTFAA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798622042;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=AMXtJwlY/KzVfsSY8n3H8+vIwuJe697XfInh0ZLCx5c=;
	b=MMlbkMV0LCDE9BZURi2Vn2/T5f9PamcVWlgAPk/MNOnqf+GBkCvXkioea3amI7JQwYMO
	 duEnhF4AphZ3gEka3kiGZ+WgfRfht6awobEYFuOcodTBvBOe+VCdM2+4FlbZur1B+ugkw
	 odX8b2WPDRAMAriwvSr6qgDJTVYcY5j8z6wLoEXkO0R7mRifnuQG+wpahSHyRXPAMzp/k
	 3o0XexQ0VTGu/0WWLjChkLHGyVvmDcbioZfbbJV+kVf3GmnZa+QwdxYvHvyxsqVwJ/Zby
	 C7C31qONC+niYlqCLKA6vQwMVZgZ772KQPALpJqmCfZ+kZbaegzVgsV+DwJ91jOWWEg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=IVslQXFL;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 25777F8007E
	for <alsa-devel@alsa-project.org>; Wed, 30 Dec 2026 10:14:00 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 25777F8007E
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=IVslQXFL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=6Ds3wZxV/H6o0Ipyh9178OguedNbKxd3Rpt+3+W9cY4=;
	b=IVslQXFLxgs80Cw8fqrpflDI1c9/grVEyezoKVtjMiBxpaINTf7lOa+krWWku7
	0jM+nZPl8xVsPh7fnKmOY65vthw6wLqZI3WRXN449yT3Wgu+T3BUGnZwWvo/7Y0K
	c6iBzZJEo0tyUu71io3rrELEB2u75bgt09juFiJXW4msM=
Received: from NUCI9.lan (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgDXvyZUyzRrmt_HNw--.62449S2;
	Wed, 30 Dec 2026 17:13:57 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: broonie@kernel.org
Cc: vkoul@kernel.org, yung-chuan.liao@linux.intel.com,
 pierre-louis.bossart@linux.dev, srini@kernel.org, david.rhodes@cirrus.com,
 rf@opensource.cirrus.com, lgirdwood@gmail.com, perex@perex.cz,
 tiwai@suse.com,
 i@seaslug.moe, j@metarealtyinc.ca, gregkh@linuxfoundation.org,
 arpith99@gmail.com, hverkuil+cisco@kernel.org, sakari.ailus@linux.intel.com,
 linux-arm-msm@vger.kernel.org, alsa-devel@alsa-project.org,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH 0/17] ASoC: qcom and codec fixes for SM8250/Y700
Date: Wed, 30 Dec 2026 17:13:55 +0800
Message-ID: <179862203595.14616.1316208625411328879@163.com>
In-Reply-To: <c77c2814-bff7-448e-b07c-c4d2cbbb5516@sirena.org.uk>
References: <03-audio-cover-20261228@163.com>
 <61ec3b3d-5c74-4920-b5f9-986c9b6ab77f@sirena.org.uk>
 <c77c2814-bff7-448e-b07c-c4d2cbbb5516@sirena.org.uk>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PSgvCgDXvyZUyzRrmt_HNw--.62449S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Wr48WF1rWw1UGrWfZr4xWFg_yoWfKFX_ur
	Wvgr13KrWUtwsxuan3CFnIgr4Svayvkr1UC392kFWjyr1rCr4UXa95Arn7Zry8X39Y9FnI
	q3Z8AayUu3Wq9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU8OAw7UUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xXv82s0y1WZcwAA3J
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 33TRK3QSC6AO4YDWLMGF67JMF4VFQYAV
X-Message-ID-Hash: 33TRK3QSC6AO4YDWLMGF67JMF4VFQYAV
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:32:20 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/33TRK3QSC6AO4YDWLMGF67JMF4VFQYAV/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Hi Mark,

Thanks for the review, and sorry for the broken v1 series. The v1
[PATCH 0/17] thread was withdrawn because patches 10+ were missing and
the series did not apply against current code.

The audio work has since been reworked and sent separately:

- qcom-only q6asm 96 kHz capture: [PATCH v7 0/1], cover Message-ID
  <179862194654.9920.5140754385607753267@163.com>
- cs35l45 boot sequence: [PATCH v4 0/1], cover Message-ID
  <179862188331.18100.14129856246413087224@163.com>

Both are based on current linux-next, apply cleanly and pass checkpatch
--strict with 0 errors/0 warnings/0 checks. The v2/v3 SYNC,
firmware-uid and hibernate changes were dropped or deferred: SYNC is
handled by upstream cs35l45_sync_controls, firmware-uid is left to
Ricardo, and hibernate needs separate discussion.

I have not resent the old v1 17-patch series; the corrected qcom-only
and cs35l45 patches supersede the relevant parts.

Thanks,
River

