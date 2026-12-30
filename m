Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A62606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:41:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=QcHTkf2G;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZAZ007nu
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id B67C0602F2;
	Wed, 30 Dec 2026 17:41:32 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz B67C0602F2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648897;
	bh=gHqSmU6WWh/RRQVouXKmzsD/iM/BKVzQlwx1Gyf6soI=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=QcHTkf2Gl0iBy0OkU/+uUohjs/UZgNhDY2NrDszNdmWF0Xq+b3vRs0Pvng9AxMMlS
	 GujkL1c7WGqiwsmBff9oidCEnL3W6vREUPmQOVdfO6kzoIL4Hu7MEpYuMF6ELFZT31
	 S/I4qIsWgDuY251kDetEi0vHxDn2iB3xZurmS1AA=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id CCFB0F898ED; Wed, 30 Dec 2026 17:33:13 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 665DFF898EB;
	Wed, 30 Dec 2026 17:33:13 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id BC73DF80571; Wed, 30 Dec 2026 09:58:17 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798621097;
	b=dTElgVYmF8ho5t49fxB/V9j5AnL9gif8BPmdFZr39dPM/EE6Ia6i+CFFsNANSC1KwlIZ
	 iht/4W36UjsfRfQnGJbW6FLx9QMuuRFfJOWgcbf8sPeuuGW1+kIj0E1eYKTWv8XzkoJQL
	 6i8lDMrMxeFMWUdraQLqmNX9AqZqECRNbWy+C6sQXYixhwKWLToF+/JDfsaSCDWDHAQTD
	 qr2Qj71h0syzxIJA6f9KvHFqPBRZ7klyhAtLOXIczf2C8wP/aq5J5rRTCdQPL5qL69rar
	 RnGkeIYXCuTcz2AcSO5GZFrGwPSphlYzDanF6Te9sdFLughuXz3sT1SVCHoTPG3YFpw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798621097;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=gHqSmU6WWh/RRQVouXKmzsD/iM/BKVzQlwx1Gyf6soI=;
	b=jEWjzffvwcYNdvA1wY3AYJ4PCM7Owf7dBtQK3UzLnzjfO17kFfbFsEGmDamlTYZRzIuA
	 LfOSrXLNQnHihxvYsP2n5F+IZsqNX7vrBWljJTihbx8nsicIsgssVOv/+uSMkI7ESSIIW
	 BJHex1IdYrCfTcXU8UGM4U3QaopfgCIP4Wr+Ndokiw0hpQKF7r9R49LGZwGbEhffQEXxL
	 aJYlWBn+IJ15KDpIMe+uvPup3zXPajiBqwMdjNsyC8jVp8M7RKN+SYFZMqdAp4bFTVwIV
	 zl5iRqtEUi2qfqoa2jYdoN9DNTSS+LrbearOZR2NBCwiTcMah5w89UbZ0ocYG6OzLdQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=ZAZ007nu;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 5C11DF80510
	for <alsa-devel@alsa-project.org>; Wed, 30 Dec 2026 09:58:14 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 5C11DF80510
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=ZAZ007nu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=OV5uKmuHj6rNGRmF7qKMz3EnE2s8zesYbxC/XOXiErk=;
	b=ZAZ007nusmPsbsGSKwF5Xhg0k8qdnn2ixfEvje1DSeTdmtbU327NgJ3BW9iQjs
	8tFR+vGyy6RQFlSie+D8M5mOQW1AY2Zsggpdd+G1uEiH1G9RZJ/5zPVqGiEvmKC4
	4DSL26/pZhzKdhS5rukVcYh3XLjItzBE1l8omOKtaMxVU=
Received: from NUCI9.lan (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgB3Nz6ixzRrK1TvOw--.58813S2;
	Wed, 30 Dec 2026 16:58:12 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: broonie@kernel.org
Cc: david.rhodes@cirrus.com, rf@opensource.cirrus.com, lgirdwood@gmail.com,
 perex@perex.cz, tiwai@suse.com, patches@opensource.cirrus.com,
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, rriveram@opensource.cirrus.com,
 yung-chuan.liao@linux.intel.com, pierre-louis.bossart@linux.dev,
 srini@kernel.org, i@seaslug.moe, j@metarealtyinc.ca,
 gregkh@linuxfoundation.org, arpith99@gmail.com, hverkuil+cisco@kernel.org,
 sakari.ailus@linux.intel.com
Subject: 
 [PATCH v3 0/1] ASoC: cs35l45: fix DSP boot sequence after firmware download
Date: Wed, 30 Dec 2026 16:58:11 +0800
Message-ID: <179862109125.17600.13250338500916123870@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PigvCgB3Nz6ixzRrK1TvOw--.58813S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrtF4rJrW8ZF1kKw4UKr17Wrg_yoWDtrX_u3
	48trWqkw1rArW3Cws7GFsIqFW3u3yjkrsrG3sxtw47tryUCr4kuasrCrnavF4kXa9IyF93
	KFWvqa1Iqr9I9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUnPGYDUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7AQDB2s0x6TSBwAA3F
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 7ZLCAMROIFUHDEXHPQEKUZ2D3O6DMVAG
X-Message-ID-Hash: 7ZLCAMROIFUHDEXHPQEKUZ2D3O6DMVAG
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:32:17 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/7ZLCAMROIFUHDEXHPQEKUZ2D3O6DMVAG/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

This is v3 of the CS35L45 boot sequence fix. The v2 series bundled boot
remap, SYNC, firmware-uid and hibernate changes. Following David Rhodes'
review, this v3 contains only the DSP boot sequence fix:

- SYNC is already handled by upstream cs35l45_sync_controls, so it is
  dropped.
- cirrus,firmware-uid is left to Ricardo's separate patch.
- Hibernate handling is not included; the upstream hibernate code needs
  separate discussion and testing.

The boot sequence change flushes the wm_adsp download work before the core
reset and then follows the vendor sequence (CORE_SOFT_RESET + PM_REMAP in
CCM_CORE_CONTROL) before wm_adsp_event() starts the core. It fixes the first
playback mailbox failure on Y700.

This applies to current linux-next and passes checkpatch --strict. It was
tested on the Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC) with Linux
7.3.11 and the corresponding board support; other CS35L45 boards were not
available for regression testing.

River Zhou (1):
  ASoC: cs35l45: fix DSP boot sequence after firmware download
---

