Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35FF1606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=K/EU+SoX;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CTaaTX8a
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 9849F60236;
	Wed, 30 Dec 2026 17:42:39 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 9849F60236
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648964;
	bh=zuTrojXiEC5VGLAIpTHtsmk8s9d9RqVA+4fjNGb191s=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=K/EU+SoXBRsVTp3fMVhw0ynEAztVP3iwAJMu8MFirmGRicMaELviW57fnrrnwp4sX
	 raE5e9jtS56IcBIVZg9lwUDLKfYunJImDzk41c6yR6yUjs2n/JeP5eIY8i4RTZbuok
	 fzKdA4ySir6CIc95jO1fYoKRvA/Gn1MtG21eScTA=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id E67CAF89959; Wed, 30 Dec 2026 17:33:26 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 81BD1F89955;
	Wed, 30 Dec 2026 17:33:26 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 346B3F80588; Wed, 30 Dec 2026 10:12:33 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798621952;
	b=bBl40AqKiSCMMnFmT0l7OvZBnZjjZszmaFaKWIqasHf9kJQ1KPjUtQBJlnRjuZ2j1iNf
	 CJ6hs/ep6rogsHys4ec0xm+NtS22S4O3H3RzhligrhFk9l+f9J/hEqnOTcFXBT8sDR97O
	 CgkL3j9mM6Wvwt+Vb1BF+gKIJZRd/kFbNiI5AE92TUatA6YWHVgKdgIqxM6u4Oh4/CQEc
	 tD41/Ul4S8s4cCLf+1VZFwdTN37ZGO3Ghgh4+1230C2/t1Q1YvPKTrqQFpEB+7/4PJz8I
	 7HYqItG+sO1s3HrYltOYY7/CurfgHp4ZUn3eRzFF7PkzKBz+LLHkzN3D3yA0VNKvGVA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798621952;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=zuTrojXiEC5VGLAIpTHtsmk8s9d9RqVA+4fjNGb191s=;
	b=M5Eabqllt+heyzvxmgO/LJZmbVU3cKtkcmQ0xAqC48wdZvKO+X8dV+E7hDTJxl2bRMU6
	 zOpmSyJkiEvdk0OgBGW1JYWP37dyGEpv3z9U3+psBU6APqJwixlCYzvQrPpsjjXyITMZb
	 aXSj4Lkfy3ghNF8YJMV5cDLRO/xkfTyFwRkGEOM8vHo9MlfgCijGq1c80ecwB/l4Jlcop
	 8bMajYoQ/pcCaUmdsRXJYpXVIkmbILMZMMxsi0+DM1Oq8BzwuQ4Bzq+grhKWZ943DvXPT
	 Kr01BjWCnF8puKRXUayDXeKGOecrFqc3gUoB4zCHm+zorIo2XHW+3SX3GVqiekHE0Zg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=CTaaTX8a;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 9DB0EF80510
	for <alsa-devel@alsa-project.org>; Wed, 30 Dec 2026 10:12:30 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 9DB0EF80510
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=CTaaTX8a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=+eAZKUyPbEJ0SWoCaAVTH3agj0C6LZSvye+NitYOigk=;
	b=CTaaTX8aTgLCY2EvKmr6VnIbtTAcTcXdX3HfO5DFxILNNrEpQa/A+Nrxz/ZKdH
	mDoLs86yGUx2R1FTDrbcbdx1YC/r7CjCz+cnkuSrV80OKRbYnu7Ht3jimjTX+50F
	TBJ709K32OPXUuA3UPBKXCu2CD6FOBG7eGvRtDN4ga5ME=
Received: from NUCI9.lan (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAX6nL6yjRrJ7pjOw--.50323S2;
	Wed, 30 Dec 2026 17:12:27 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, pierre-louis.bossart@linux.dev,
 srini@kernel.org, david.rhodes@cirrus.com, rf@opensource.cirrus.com,
 lgirdwood@gmail.com, broonie@kernel.org, perex@perex.cz, tiwai@suse.com,
 i@seaslug.moe, j@metarealtyinc.ca, gregkh@linuxfoundation.org,
 arpith99@gmail.com, hverkuil+cisco@kernel.org, sakari.ailus@linux.intel.com,
 linux-arm-msm@vger.kernel.org, alsa-devel@alsa-project.org,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH v7 0/1] ASoC: qcom: q6asm: allow 96 kHz capture
Date: Wed, 30 Dec 2026 17:12:26 +0800
Message-ID: <179862194654.9920.5140754385607753267@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PygvCgAX6nL6yjRrJ7pjOw--.50323S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrZr4fKr45Xw18Kr45XF4Utwb_yoWfAFc_Wr
	9rGF1Yk3yUtrZxJa1xJr13XrySkw48CrW7Ww1kWFsrXryUtF4kWwnrZayvyr1kXa9YyrZ8
	Kwn5WasYv3W29jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU0b4S5UUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xvY3Gs0yvuJKAAA37
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 6SKB2HRTQVQCWJRACYF6QVZY2TYJTUR4
X-Message-ID-Hash: 6SKB2HRTQVQCWJRACYF6QVZY2TYJTUR4
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:32:17 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/6SKB2HRTQVQCWJRACYF6QVZY2TYJTUR4/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

This is v7 of the qcom-only audio series. v6 was sent and then sashiko-bot
noted that the commit message described 12 kHz and 24 kHz as existing
rates and omitted 88.2 kHz. Because the hardware capture table previously
used SNDRV_PCM_RATE_8000_48000, the intersection with the DAI mask masked
out 12/24 kHz; v6 therefore newly exposes 12 kHz, 24 kHz, 88.2 kHz and
96 kHz. v7 updates only the commit message to state this accurately; the
code is unchanged from v6.

The 4096-byte period cap remains documented as a separate pre-existing
limit. The patch applies to current linux-next and passes checkpatch
--strict. The Y700 96 kHz stereo S16_LE capture test (384044-byte WAV,
rc=0) and the compile-test of the equivalent mask in the Y700 7.3.11 tree
are unchanged; runtime validation of this exact upstream mask is pending
a reboot.

River Zhou (1):
  ASoC: qcom: q6asm: allow 96 kHz capture
---

