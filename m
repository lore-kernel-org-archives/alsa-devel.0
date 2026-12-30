Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC1DC606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=JkYeFebJ;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=i991qRFJ
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 3256C6022F;
	Wed, 30 Dec 2026 17:42:07 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 3256C6022F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648932;
	bh=tgm9PhU3maGgy+VVestEVykGj7SUqfdXSOIpacaEomU=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=JkYeFebJe9tMHcsjnZo+esad0eRbRGdsBpZH9PItLV/hCeemq0sUx1f6Ch3kNXe72
	 dG5AJFGgvsGviUpdFt30Y2CcIXKaVnRZlsLUwi1cvFNHnK9D3BR42wUYMRanrA0fN3
	 9092s+tVJm+zy8vD+ktBJFFRShW5ZlCLZD3kGNqM=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 7EB55F89924; Wed, 30 Dec 2026 17:33:20 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 072D6F8990B;
	Wed, 30 Dec 2026 17:33:20 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 01AF9F8007E; Wed, 30 Dec 2026 10:11:30 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798621890;
	b=FhsSqYMOWZcjclz5J41p8u2qyPioSu/jwsKFnubExYVNUYrRDqG3eVCGk8O6llWOqVuD
	 ARuCNY1E9zqEqkx15eNm5cAPlHv77oRI/4RCzYM+fqbhPJjjW1kgHmRt9X/0kPuobYEls
	 RfH1CYmRkF76so/WGgoyCwIJ0qddEmtegiZ4iTRotFN/6cYbspBVclJiZ3xNezLPCvQpW
	 cfkTZZxBOOeJWj564L6eJePfNuLTO5l0G+jWFZGAPkO75pwH7Xpo7EA/TlzMif+9F/JjX
	 WNUCIvUQhp4rdVXGqYURonKLTQgbWJthS+xPDa3RLh38V9GtNbQUQ143emb1cX4xRtw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798621890;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=tgm9PhU3maGgy+VVestEVykGj7SUqfdXSOIpacaEomU=;
	b=NhtyovOyd4OsUVjhOwMqubBnuL6bZolO4rO+vMS5it1WY21cTcptT5s5mIe7TQkOpEFr
	 DjaqJDuuB6lWxdZnvXJBk2akM1UP0L8QQoVDyebN3XG/3dmw/ryC7CIplwodrbEPJeW8u
	 rw8FM1XZziVJTLUDmRIgKbX9iNoz7+O6alH9Xt9tKoO9jehUhzVUqqR7HydzyXiWc1vOU
	 mdRhAWCzIqhlKAJtbcOh214GZ3ZGwgpEv1V443fU+6Z2/Aq3A1h5YpWC8Ov4puzzyh2KA
	 WoNgqdrkEYSxMl3tq7O/GKCDiDjnPKOMM19ytLc3fQCB0QDVpGRpN+m+ELw1GHRmHBw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=i991qRFJ;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 5D797F8007E
	for <alsa-devel@alsa-project.org>; Wed, 30 Dec 2026 10:11:27 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 5D797F8007E
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=i991qRFJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=eDIL/SB/YcisOtgkVtHp6ECMuf5hbXATNXh7l33Hja0=;
	b=i991qRFJ9fKQ7YB7+j+PzofgfizGFUTFDKzM9EBh8Txl7926PSvUNXztDIz8Ln
	WJ6U1yNtbSP//OEkVgcWY5J3elyjbtwL8VngVwwLi8Vv7Ot9Gwmh8vHip2qBEyVq
	weLUQugIxFtesu7YRQEGzEuoLBy2pUXWcXJgd6u7MdYFk=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id
 _____wD3fx27yjRrNiuFSg--.50623S2;
	Wed, 30 Dec 2026 17:11:24 +0800 (CST)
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
 [PATCH v4 0/1] ASoC: cs35l45: fix DSP boot sequence after firmware download
Date: Wed, 30 Dec 2026 17:11:23 +0800
Message-ID: <179862188331.18100.14129856246413087224@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD3fx27yjRrNiuFSg--.50623S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7XFW8Aw13uFy3WF4rKr1kuFg_yoWkXFg_uF
	W5XrWDG34xGFZ8KwnrZr4YqF1fZayjkFyqyrnrtay3Kry8Jr4xua4qkrn3Ar18XrZayr9x
	KrsYg3ySy3yS9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUnoa0PUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7BzJzWs0yryBlQAA3J
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: QK2CYV6XLILYXTRJMANBLCR5D4YN4C2F
X-Message-ID-Hash: QK2CYV6XLILYXTRJMANBLCR5D4YN4C2F
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:32:17 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/QK2CYV6XLILYXTRJMANBLCR5D4YN4C2F/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

This is v4 of the CS35L45 boot sequence fix. v3 was sent and then
sashiko-bot found two issues: the boot sequence should use the wm_adsp
pre_run callback instead of flushing dsp.boot_work and ignoring regmap
errors in cs35l45_dsp_preload_ev(), and the commit needs a Fixes trailer.

v4 moves MEM_RDY, CORE_SOFT_RESET and PM_REMAP into
cs35l45_dsp_pre_run(), registered through dsp->pre_run. wm_adsp_run()
already flushes the download work, and cs_dsp_run() only invokes pre_run
when cs_dsp.booted is set, under pwr_lock; the callback returns any
regmap error before cs_dsp starts the core. The commit also adds:

  Fixes: 74b14e2850a3 ("ASoC: cs35l45: DSP Support")

The SYNC, firmware-uid and hibernate changes from v2 remain dropped or
deferred. The patch applies to current linux-next and passes checkpatch
--strict. It was tested on the Lenovo Legion Y700 Gen1 (TB-9707F,
SM8250-AC) with Linux 7.3.11 and the corresponding board support; other
CS35L45 boards were not available for regression testing.

River Zhou (1):
  ASoC: cs35l45: fix DSP boot sequence after firmware download
---

