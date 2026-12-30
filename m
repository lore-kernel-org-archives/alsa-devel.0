Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3054E606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:44:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=ZS6YRmgE;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ma9TxIvw
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id A3660602B0;
	Wed, 30 Dec 2026 17:43:57 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz A3660602B0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798649042;
	bh=g+5xP4p02XY+lam2HYT8/pDacDN5DTvdGBKc7fK+PAQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=ZS6YRmgEhUocHwTrpCp6/FPvJubJazmjvp2l1sI8yC4xaKLErmvP2/lU3jH5nLIKh
	 1dpegvdtOcG947GuTADRmyVnlnT/MKO+3h4iSFrTNzPn/OjXNwp7EaKiLPkFkmJgL0
	 Up0tPE4723X/kfOM/IulG7M4L4kjhvhDgP4tWklk=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 94123F80714; Wed, 30 Dec 2026 17:33:41 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 31E36F899D8;
	Wed, 30 Dec 2026 17:33:41 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 001F5F80571; Wed, 30 Dec 2026 13:52:07 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798635126;
	b=JkqiKddEd0HgWsafLSnEdEDzpyE4kxaOEP0ykY+vbTJhzqseOMxvRgxAd81xrhFD4gCD
	 mw0XRLdX2d34NR4Alzwr2Xax0vBuaQjAZu0hWeI6+vZyk4yO9elfnGe1sqmiI94YgdCj7
	 EyB8pbim81N4zqgTmme3OzpuZJSPUJwgbtiQySR+JGDFD3wMcLh5V+1veiVQTrh32A6N0
	 mqstb8YkrhVncIJ0OHu5q3xa/kNIq8qVexsC+CFG8TeeSRM7Jvdr120U6OfS7O92o6rHq
	 bPj8w5q+dWf48EpXnJFN+0v7WAh5TFtQPgXz3B9KYlK9aJtTiTezMjgu+A57akSWn0A==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798635126;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=g+5xP4p02XY+lam2HYT8/pDacDN5DTvdGBKc7fK+PAQ=;
	b=TXO11P3hO9FE4Eo5wLP2rp2OEWMacQ6B1Lb5dq1yqqrQk08uuxUDKlAy4oU8Om5+pf+I
	 vIKNZuy3vhBBYHUJuehqj/YR4PMze4WCZ0q3ukN+AfaZCml3eg2aTTOGBoiVwqBfpuahk
	 sHiC9rhmODaULsLQQ7Jz6VSCR5yYBX9sckm18j025a4b9rfSiwU8Qg/FGfBoMhXovuHMB
	 6ykUjHCL3hE/pqXZmlVY1WMiugXgDtjY5ndjE8v0d+DVrLLDrsEEm5kJzjdTSL7YfGRgd
	 2E8q5Dl1l33hVW6DZ2ujHgQW0v/ayydUcatDNR7z5tjQ9ak7koaWYEdyRcHHn81O1xQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=Ma9TxIvw;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id CBDDCF80095
	for <alsa-devel@alsa-project.org>; Wed, 30 Dec 2026 13:52:04 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz CBDDCF80095
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=Ma9TxIvw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=g+5xP4p02XY+lam2HYT8/pDacDN5DTvdGBKc7fK+PAQ=;
	b=Ma9TxIvwnBGgdEyfORrGEr57uLRFSX9CmukEyAPjTu/HWNoGtx2ewpa1w4AMgF
	WhteHdb8SCfJZXDeg+rWchhNZ+DwqGhyYRD5RXYlFXyiG+BkDfu2j+KdQyKwL5WC
	HZtZ8N/0VfDm3+gG9RFoS55tRbCVomAXOYzoJjKsW21fE=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id
 _____wDnx8pv_jRrw+VJSQ--.3472S2;
	Wed, 30 Dec 2026 20:52:00 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: Mark Brown <broonie@kernel.org>
Cc: vkoul@kernel.org, yung-chuan.liao@linux.intel.com,
 pierre-louis.bossart@linux.dev, srini@kernel.org, david.rhodes@cirrus.com,
 rf@opensource.cirrus.com, lgirdwood@gmail.com, perex@perex.cz,
 tiwai@suse.com,
 i@seaslug.moe, gregkh@linuxfoundation.org, arpith99@gmail.com,
 hverkuil+cisco@kernel.org, sakari.ailus@linux.intel.com,
 linux-arm-msm@vger.kernel.org, alsa-devel@alsa-project.org,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v4 0/1] ASoC: qcom: q6asm: allow 96 kHz capture
Date: Wed, 30 Dec 2026 20:51:58 +0800
Message-ID: <179863511893.16016.3179035868889332795@163.com>
In-Reply-To: <62384610-ecb4-4dc8-b624-ba68e8506a70@sirena.org.uk>
References: <179861959953.8848.1038507440272515679@163.com>
 <62384610-ecb4-4dc8-b624-ba68e8506a70@sirena.org.uk>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wDnx8pv_jRrw+VJSQ--.3472S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU5iSdDUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xDDx2s0-nB+OgAA3q
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: SERVMTKWO73S3T6YMGW47XDQ4YFOHJBV
X-Message-ID-Hash: SERVMTKWO73S3T6YMGW47XDQ4YFOHJBV
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:32:21 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/SERVMTKWO73S3T6YMGW47XDQ4YFOHJBV/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Hi Mark,

Thank you for the feedback. I agree, and I will stop sending cover letters
for single-patch series. For future single patches, the changelog will go
in the commit message and any administrative notes will go after the
`---` separator, so the information stays with the patch and mail volume
is reduced.

For context, the q6asm 96 kHz capture submission has since been withdrawn
(v7) because it overlapped with Jiekai He's published WIP work; I will
coordinate with him before any resubmission. I will follow your guidance
on future submissions.

Thanks,
River Zhou

