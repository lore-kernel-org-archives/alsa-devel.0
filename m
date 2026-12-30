Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D56E4606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:40:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=WsoiIpOh;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XDh+rc8+
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 5D979602C1;
	Wed, 30 Dec 2026 17:39:56 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 5D979602C1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648801;
	bh=4FxJSr0al7ULMbQPM/emnBAM33Rp6gH1BMGzU2eqWqI=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=WsoiIpOh+EFy0bOBpyAmgygC9xTacAXfMcA4OEgpqqRWm+q/+Fj+5DRHyNwAmCudT
	 +H/jt1EQKLvf2CO+ZYfiuMcI/yNpw2kNR77R1Q6HMEneLr6KWGgtguljJlk+URVdEj
	 U13z1J2GOdoasVd2ERP5HfOBJLo0PV5grPB9O4OE=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1C453F89845; Wed, 30 Dec 2026 17:32:58 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id E43E8F89840;
	Wed, 30 Dec 2026 17:32:57 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id CBE96F80095; Wed, 30 Dec 2026 09:33:26 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798619606;
	b=go8dvpRSU3N0ESmR3j4fTTHEm9Sr1BcCAtFGwQ1zDCw5vBUp4c9lEvHKnT4ERopAYBVa
	 NZhiCRqZf0Vqy8gVOafhzfGfrE85kv2Jx1MA0RgkDr5a4ynFQ+XH1RsF0FzNk4iCTjy7k
	 GnJqbfnxBAPplS++4SYSO7mY8Cz3KDyjIabBkLh00q59bZEI7ozfa+5ezdHH6WZCzsjTR
	 n6xe3op2DGlF3V0vBUO7VOcfuP2MOw7++xCN7Fi17L4BxB8wyfPQmPQllH5hY8CYqwSB6
	 bSDCXZTXLaVmHqnScONY+01Mp96eBjH2A1UNzVKlZY+vvDCCFHMnSB91alfKp00xTmw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798619606;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=4FxJSr0al7ULMbQPM/emnBAM33Rp6gH1BMGzU2eqWqI=;
	b=nGO7LiI4Gpnbg6Of9bmDOC0iyjJMVaDiCcNfYz8oUCF8QqHWyYVLZEdn0xjaiFxQNM8s
	 fcUTKgb6T6FFXJTAKhcfYsym9f+DSSV4Vrqwy4+jzrB6HtoE3hkw2MyMHlEsP6b4aGRIr
	 KhNUlESQQTEFXbkPeKK0XEds1zFQMq294uF6l0BTQKPbuAkb4y9VFHtbW3Ui18hKU/FeC
	 WQ14EfEt8/3SyWhzF07e41LatdyOP0H+r+TpcmVy0B9nmk/4wyfh6rJDfJ4NlopwkiJZJ
	 3YvE3QxqkqhTt3kzWyyd4Crc0lPzasr66i8a65TrhgrizQ9Htu+LY1PVMS761eEL/YA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=XDh+rc8+;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 62231F80095
	for <alsa-devel@alsa-project.org>; Wed, 30 Dec 2026 09:33:23 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 62231F80095
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=XDh+rc8+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=akWWbzfeKGsns1nyZQPnxnaml9IHVrp1YKZsIY/WLtI=;
	b=XDh+rc8+u1+nxe5zEC43aFbmcVfVzR/rZg8EyDSLhZirpHkBx8upUBR+GGvhrX
	Jg8kOe0mkPF3XPe3T2H9+Yf7lRogadda+/F5PaQaUEH9LWqve6tcKi9ouzOYR2pC
	sIXa45ek0rQIHB2pbQLCMQehhm4xvxtpt0MVS8DwngglE=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id
 _____wAnL5jPwTRr1oiWRQ--.45088S2;
	Wed, 30 Dec 2026 16:33:20 +0800 (CST)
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
Subject: [PATCH v4 0/1] ASoC: qcom: q6asm: allow 96 kHz capture
Date: Wed, 30 Dec 2026 16:33:19 +0800
Message-ID: <179861959953.8848.1038507440272515679@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wAnL5jPwTRr1oiWRQ--.45088S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Gw1kXr4fZF1Dtr1xZrykAFb_yoW3GFXEgF
	WkAF97t3y0yFW3J3WfGrnIqFya9F10kwn8trnxGay8Z348Jr4fG3Z2yrn7Z3W8X3yvyFsr
	KrnYq34jkanxZjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU0DCztUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xCMkGs0wdDJ-gAA3e
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: SLRVOBFYKNY4O6V2SKJLRSHEBK5VBPBI
X-Message-ID-Hash: SLRVOBFYKNY4O6V2SKJLRSHEBK5VBPBI
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:32:03 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/SLRVOBFYKNY4O6V2SKJLRSHEBK5VBPBI/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

This is v4 of the qcom-only audio series. The v3 2/2 patch that capped
SM8250 playback to 48 kHz in sm8250_snd_startup() is withdrawn: review
found that it affects every sm8250 machine driver board and backend link,
uses the DPCM backend startup layer incorrectly, adds an unintended
44.1 kHz floor, and races with hw_constraints. That Y700-specific limit
needs a board-specific or CS35L45-level design.

This v4 keeps only the independent q6asm 96 kHz capture patch. It applies
to current linux-next and passes checkpatch --strict. Tested on the Lenovo
Legion Y700 Gen1 (TB-9707F, SM8250-AC) with Linux 7.3.11 and the
corresponding board support (96 kHz S32_LE capture).

River Zhou (1):
  ASoC: qcom: q6asm: allow 96 kHz capture
---

