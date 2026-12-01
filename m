Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCED5606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=Gc1NDWxm;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=GTkflbIw
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 5AEF2605DA;
	Wed,  2 Dec 2026 11:53:53 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 5AEF2605DA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208843;
	bh=cx9Ft0HAn6931ufWpWJpuHLzRrfNRFVXqZUQFXBN/64=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=Gc1NDWxmiw/VD/PYgpYSnavT4lAYpSdSU7kcV8TMMLmXL/q39yLKVfowhzl9xqIAO
	 gswfraBBnhrZ8OTTO8lyprvS/Sl66KHBeqOFMEmTY56t4wxZEkU9df/EBsGyCXPD6u
	 XXFOYp68pJLEiT/579XmitlHb64EF6W/lwpQMaww=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 34D8BF89BFC; Wed,  2 Dec 2026 11:39:09 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id DC395F89BEF;
	Wed,  2 Dec 2026 11:39:08 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id F111DF8053D; Tue,  1 Dec 2026 07:03:28 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796105006;
	b=jOPMgYRZocpBrZSFitKYRKImYLkxkhlepIncFhi0de/LQ4GmUGPeZgHXksRecPdhdrwc
	 EwLQ5mFoRqCz4phwpvp7H6zQSIN24ZkCygbQOIcvOlp19YRYpKheV3msWAuUYwJfQOs2P
	 85nyQrCI51MuiORBBLOTQFZ95SpYfJC7TjbzJzW1nNv80RTbI8zdRmEk3xjkbYOPiUqUW
	 s4ladgL7AtDL6CS5BpmfKHpfQ0bELjqZwiFT10SoOJlM6qw06ru2O9fyxKB/CejAEss3P
	 LTmGR31cVFHmxswj1esPmjqt3KaESfx2sU4kkivSJNNvxZFgIWRPjiW8pRHFqFShi5g==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796105006;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=cx9Ft0HAn6931ufWpWJpuHLzRrfNRFVXqZUQFXBN/64=;
	b=J3Ix5uAE7LydeMmpBvGz0csAZti245wqxmkO9wuJhRjoaZMuuf6budco5X3VCFEGXgHo
	 nGsB7tAAlnr7jDOt2l9XyzSF1XREgmwBgsR4nctPoq2V7KOM/MGs1yzouabzK3igWk36f
	 o8Oj7AFsbPQa8kJ2nW9rLwhaFE0gj2ajDzpDYE7jgv9C0To4++3fUzRUYQldMXRl0WvVf
	 4E4MeTuxaxg+Il+1atcg2PouPHZYdeXyDsyESH7J2uJEUMb/pOe3s82aMvaL8e/ploLlJ
	 GXjN2273Onf0JeWUrOmcab5XfInIoiNDzhp90lPuteUBGAXEUtuN5O0wtM7MvxVcnqQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn
 header.a=rsa-sha256 header.s=dkim header.b=GTkflbIw;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by alsa1.perex.cz (Postfix) with ESMTP id 1C4C4F8012A
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 07:03:22 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 1C4C4F8012A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn
 header.a=rsa-sha256 header.s=dkim header.b=GTkflbIw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=tHfWx4/SA5
	Ll/heIM80HinVAn6cXGNc5PJNigjeopcU=; b=GTkflbIw9FT3h7/roZnxxZVi15
	Pqyj/9ej/HOkfuXI66Vs+BmCzsF8AdRwq4BHRvIbZm+GCDZzYPo86iuXzE3MOtci
	caIYg0N1FpQGc21xJPWtgU0O0U6/d9+k7Xvgx5hDi3viiXTFiL5FuZU547+qASF0
	B3JMJmmpVPpAdJR9g=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgBn0yceYw5rl2gVAQ--.485S2;
	Tue, 01 Dec 2026 14:03:11 +0800 (CST)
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
Subject: [PATCH v3 0/2] ASoC: aw88461: add the Awinic AW88461 speaker
 amplifier
Date: Tue,  1 Dec 2026 14:03:08 +0800
Message-ID: <20261201060310.2982169-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: 3pYKCgBn0yceYw5rl2gVAQ--.485S2
X-Coremail-Antispam: 1UD129KBjvJXoWxJF1xZw4xZw13Cw43AFy7ZFb_yoW5AF4fpF
	s5G3s5tayDGFWfC34ftw48Ga4rAFZ3Ga15GF1ft3W2kw45JryIyrn8Kw45uFW7Crn2v3Wa
	qF4a9395u398AaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvGb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8Jw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkI
	wI1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr
	0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY
	17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcV
	C0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY
	6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa
	73UjIFyTuYvjxUqiFxDUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2sOByIAjwAMsT
X-MailFrom: xiaqinghuan@mail.ustc.edu.cn
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: OKQDCHUGAVU22JNC4R4WYNQBE3F6QLTN
X-Message-ID-Hash: OKQDCHUGAVU22JNC4R4WYNQBE3F6QLTN
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:35:54 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/OKQDCHUGAVU22JNC4R4WYNQBE3F6QLTN/>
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

Changes in v3:
- aw88461_down() now also drops TXEN and restores the volume to 1023, so
  the chip is parked in the same state aw88461_stop() leaves it in.  The
  helper is entered from any failed step of the stop/start sequences, and
  without this the next start() would bring the chip out of power-down
  with the transmitter already enabled instead of following
  PWDN -> PLL lock -> AMPPD -> TXEN, and would unmute before its fade-in
  had reset the volume.  Nothing else changed; patch 1 is byte identical
  to v2.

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
 sound/soc/codecs/aw88461.c                    | 657 ++++++++++++++++++
 4 files changed, 684 insertions(+)
 create mode 100644 sound/soc/codecs/aw88461.c

-- 
2.53.0

