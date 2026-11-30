Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF6F606A33A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=TdcIqznL;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=fygy4OjP
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 04FF16051E;
	Wed,  2 Dec 2026 11:51:34 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 04FF16051E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208704;
	bh=EV+6udps6Li3QMoW2l5VUQVwY6VGCmWKBOPt8cqrVdE=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=TdcIqznLvatRb65OICikQpRdpLN/WnfYmck7DFFtGmppE/TyfbWXuAqUPMRdSUEds
	 ww7lfisQr7RKRxsXz0UMfVEk2K43UWaVvCI3ZeFmw1QzNgkOffjQspSNgqnozpJfeO
	 2Ne4GyWU+74MtXmISg1F54ESBvpTk2UmhOHQ+K0M=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id AF0A7F89B38; Wed,  2 Dec 2026 11:38:22 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 8A9D6F89B30;
	Wed,  2 Dec 2026 11:38:22 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 6248CF80589; Tue,  1 Dec 2026 00:48:02 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796082477;
	b=re1DGSZrxc8DC6LKA7WZRHNNhyDzh75fBzXmOXz8La9Lr+DHcB/6E+uVWhCsjRVFBciT
	 N5+3X6fmP1yQIDu07jqyZ7oeCGW9fWFiqMy3fZhtsrJ3AGnt3QCifPFDRGaM5yIxrfWja
	 Nk7ARMWftOt9EJwIWbuG+eI9cJCJMx7V0abEikcND9ARY5D3i2wxv1WBaJmYz3zTQQA1q
	 FdheDCmXLm7q113wKU6t8yK5Znmb5/Pd10o1BsAXXKBlIqDI3Kjsex4B4ZxSSImq/gi/G
	 Y7oaG9fKyYSLatWye6i+jyyjFEhjTj7YKuXYwnjpiAOL8z7w/Qdz5npe88QVRt/glDQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796082477;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=EV+6udps6Li3QMoW2l5VUQVwY6VGCmWKBOPt8cqrVdE=;
	b=mssXSgJSTV/iPf/z2h27uJd6sl8Mh7vDY1YbTzy+oy0TLRxOwjYbHMB55wRK+lUft+P/
	 EgzJLmaE4iA/Rul5ekXZdOanHrD8T6YWbFvRggHbLJsdo+oL86wfTUb2x/YAtjaInbRPp
	 SxpcfpmOdr9ATMz//FEBOgVAzhpeleyWHN5vs+3NPTiMKR9KQRZ0P8iZCFLQ+Gjt1JNhK
	 tVSJ+imYlHPCAqn9NvH00VpzdbGu3rP14HBeT+UKqJGJNp7YyfteaXysWEBEq3KY2T6GO
	 of1FMVZHUdFnaG4rKH5XlNYAJht6ENA82yhzmitUOnExpTEur8p8bW5Sb1ivuapMiTg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn
 header.a=rsa-sha256 header.s=dkim header.b=fygy4OjP;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by alsa1.perex.cz (Postfix) with ESMTP id 515A7F8012A
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 00:47:53 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 515A7F8012A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn
 header.a=rsa-sha256 header.s=dkim header.b=fygy4OjP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=mgLGWzkTcB
	++nrqoSG89tEKFDYli3PoCaCpzNG7EuQU=; b=fygy4OjP3QQ/MrMHunRiU9XBkn
	JiZTJkWuL7ySRkRAIG3nZWSBxg2AUZYrvKEEUbC1iZaPlERtRapAyYaDv35M9bXA
	uMzFps7YqK3zrYbhJ2UeUmSiqMYENxKpvFVcuxWtska2IIS+hrz20NcMFFLwFs55
	H93R/fWRARILaFYpE=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgD3azAhCw5r_qkTAQ--.3395S2;
	Tue, 01 Dec 2026 07:47:47 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: broonie@kernel.org
Cc: lgirdwood@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wangweidong.a@awinic.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] ASoC: aw88461: add the Awinic AW88461 speaker
 amplifier
Date: Tue,  1 Dec 2026 07:47:43 +0800
Message-ID: <20261130234745.1063224-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: 3pYKCgD3azAhCw5r_qkTAQ--.3395S2
X-Coremail-Antispam: 1UD129KBjvJXoW7WrWfCrWfuFW7GFWkKr13CFg_yoW5JrWrpF
	s5G3sYqa1DJFWrC34ftw48Ca4fAFZ3Gay3GF1fta4UAw45Xryxtrn8tw45uF47Crn2v3Wa
	qFWa9rZ5uw4DAaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY
	04v7MxkF7I0En4kS14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r
	1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CE
	b7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0x
	vE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAI
	cVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2Kf
	nxnUUI43ZEXa7IU56yI5UUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2sNCfk+7AASsG
X-MailFrom: xiaqinghuan@mail.ustc.edu.cn
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: AFHLKMQ4V3KB3WLJHOE3NO24HRUN32GW
X-Message-ID-Hash: AFHLKMQ4V3KB3WLJHOE3NO24HRUN32GW
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:35:47 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/AFHLKMQ4V3KB3WLJHOE3NO24HRUN32GW/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

This adds support for the Awinic AW88461, a speaker amplifier of the
AW88xxx family that is used as the speaker PA on Lenovo TB322FC (SM8750)
tablets, where two instances drive the left and right speaker.

The part reports PID 0x2308 and is tuned from an ACF firmware image, so
the existing AW88395 device library is reused for parsing and profile
selection.  It differs from the other family members in two ways: it has
no sample-level VCALB backup register, so the startup ramp is done by the
driver itself, and it is always wired to a reset GPIO and always needs a
firmware image, which is why the new compatible makes both properties
mandatory in the binding.

Patch 1 extends the existing awinic,aw88395 binding, patch 2 adds the
driver (Kconfig + Makefile + sound/soc/codecs/aw88461.c).

Changes in v2:
- Do not latch a permanent error when the start sequence fails.  The
  amplifier is parked muted and powered down, so the next playback can
  retry; the reset line is cycled only for a real hardware fault.
- After such a reset, replay both the ACF register sequence and the I2S
  format computed in hw_params(), which the reset would otherwise drop.
- Only over-current, over-temperature and boost faults are treated as
  fatal, and they are checked inside the poll loops, so a stuck clock
  fault ends as a retryable power-down instead of a timeout.
- Select the Music profile by name for V1 ACF images, whose profile ids
  the library renumbers sequentially.
- Initialise the software volume to the profile level, so the amplifier is
  not stuck at maximum attenuation before userspace sets a level.
- Verify the expected SYSST bits after each poll loop; a stop/start race
  could otherwise enable the output without PLL lock.
- Add the driver to SND_SOC_ALL_CODECS.

*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.

Qianhui Xu (2):
  ASoC: dt-bindings: awinic,aw88395: add the AW88461 variant
  ASoC: codecs: aw88461: add the Awinic AW88461 speaker amplifier driver

 .../bindings/sound/awinic,aw88395.yaml        |  11 +
 sound/soc/codecs/Kconfig                      |  14 +
 sound/soc/codecs/Makefile                     |   2 +
 sound/soc/codecs/aw88461.c                    | 645 ++++++++++++++++++
 4 files changed, 672 insertions(+)
 create mode 100644 sound/soc/codecs/aw88461.c

