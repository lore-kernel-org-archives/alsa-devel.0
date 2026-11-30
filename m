Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B12D5606A329
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=lLOZYesm;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=SwkDBItP
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 6AAAE60420;
	Wed,  2 Dec 2026 11:42:38 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 6AAAE60420
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208168;
	bh=x6sTCUP028rsz+cvyBfMdjAZ5RQK6JK1hpy9C/RcIvU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=lLOZYesmmYQUceumQpWxREDTPtWtRisDyWXqvT1QcpU24l6tqWfZvI7wbplmXfoy8
	 uXZM3H12WaJ/kU+J8P+WLmDZCiqbEhdMmKxDB2mshWCJm/oAH+YClXTTIaBVjd+O0n
	 1KdS5sPxBj628V2+Eevi9yKTbXqWIlMrwZl6y9X4=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1120EF80682; Wed,  2 Dec 2026 11:35:12 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 14A27F8987E;
	Wed,  2 Dec 2026 11:35:11 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id E22ACF8026A; Mon, 30 Nov 2026 16:28:59 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796052537;
	b=Gcb+IdqP7h6jjbYzNGE2YV5JVa6MS5WEAy3hbZVlG4dtEeXUBu7/PQIPCMIglU4RqSty
	 tmXT2E9Psa9VDRrv+sKn3+4afbL5LnftHLn2fDg+mUR2lsUlsQXjKp0sJRTj4PaHJ5Z2+
	 HM4A654//03HE/EJ470xAcyk4sI2NqBElYMl6be25Hc2snct0i8vfh8E1VmrOAVEN618/
	 uvwWqJr94A2LK7WVienvLjALQ50Z2l5xPR7Q72AwwaYy91aZagFVZQBRzw9LrEi2pRH+l
	 BG2acRqBMPnjv/rAuQTCEwhPaYeaiVggvmeBvOlMA1IUCalgToCa9Nur2cGnxevNvnw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796052537;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=x6sTCUP028rsz+cvyBfMdjAZ5RQK6JK1hpy9C/RcIvU=;
	b=lQhkqXp9HjSK2944Q+TLrez6EEi8I+CpEht1BWwPqnL+8BygQSqIJp5l5c5JHmaa8qHB
	 I6Ep6G52oIiG98xApLG05jbx62RmR0WYLSrmvtD6zB5d4LUFP5+cdABPwFclEowBZihJU
	 VNsGa5ozgZ1fkZSBv7MK+pKRq+IIfdB1BUNvRyP21pjkA38FcxrjvRMBhfRzsT8KvNCI5
	 NryT8ipt9ApJMGCFXYA9gk4QPBYLY6w8NTA+BsyiBFQDB6rJJTNm/4oujXXRd1uk9HUXG
	 S7jB+5s+Hl98KxhQuwSINAUvFeQS/pPfK0nN5EpYLjto/S4bICzXktj/RWNDTSwfjDA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn
 header.a=rsa-sha256 header.s=dkim header.b=SwkDBItP;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by alsa1.perex.cz (Postfix) with ESMTP id C89D0F80152
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 16:28:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz C89D0F80152
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn
 header.a=rsa-sha256 header.s=dkim header.b=SwkDBItP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=zU2026L6Ei7EZLKiwfJO2Y0xK5MljAo7mW
	O0fGrq+Qc=; b=SwkDBItPa6UMJu84FDT5MQl8b07/lduZqNsllNuyCoANuQxPll
	8P6b3qtYQyqPz2Rec8hea4eG6sIjtU557AfqBmGzImG4wtx0cIk98JXJtTcnKonA
	27pnXMSh65EDGhSXBF+3ak6YIAqbhiAN6XK/TZmQb106XcLWuMh4WaXEc=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgDHSD0mlg1rbRQSAQ--.1304S3;
	Mon, 30 Nov 2026 23:28:46 +0800 (CST)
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
Subject: [PATCH 1/2] ASoC: dt-bindings: awinic,aw88395: add the AW88461
 variant
Date: Mon, 30 Nov 2026 23:28:37 +0800
Message-ID: <20261130152838.979263-2-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130152838.979263-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261130152838.979263-1-xiaqinghuan@mail.ustc.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: 3pYKCgDHSD0mlg1rbRQSAQ--.1304S3
X-Coremail-Antispam: 1UD129KBjvJXoW7CF4kAF17XrWDKr1rZF18Zrb_yoW8Xr4UpF
	s8Gan7tFW0qF47A393ta48Ca1xZFyDGFy5CFy7u3W0qr95JasYvr1DKw1UZr4UuFn7Xayf
	GFWvgr95GF4rtF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPGb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c
	02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE
	4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7
	CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1l
	x2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14
	v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IY
	x2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87
	Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIF
	yTuYvjxUx5EfUUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREGB2sLZCEIpAAwso
X-MailFrom: xiaqinghuan@mail.ustc.edu.cn
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: UX2TAWT7QA5LGBWCYCRY4YKF2KEHMFOW
X-Message-ID-Hash: UX2TAWT7QA5LGBWCYCRY4YKF2KEHMFOW
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:33:32 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/UX2TAWT7QA5LGBWCYCRY4YKF2KEHMFOW/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

The AW88461 belongs to the same Awinic amplifier family as the AW88395 but
is always wired to a reset GPIO and always needs an ACF firmware image, so
those two properties are made mandatory for this compatible only.  The part
has no phase-sync input, so awinic,sync-flag is rejected for it.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 .../devicetree/bindings/sound/awinic,aw88395.yaml     | 11 +++++++++++
 1 file changed, 11 insertions(+)

*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.

diff --git a/Documentation/devicetree/bindings/sound/awinic,aw88395.yaml b/Documentation/devicetree/bindings/sound/awinic,aw88395.yaml
index b9abb10..20a74e9 100644
--- a/Documentation/devicetree/bindings/sound/awinic,aw88395.yaml
+++ b/Documentation/devicetree/bindings/sound/awinic,aw88395.yaml
@@ -23,6 +23,7 @@ properties:
       - awinic,aw88261
       - awinic,aw88395
       - awinic,aw88399
+      - awinic,aw88461
 
   reg:
     maxItems: 1
@@ -60,6 +61,16 @@ required:
 
 allOf:
   - $ref: dai-common.yaml#
+  - if:
+      properties:
+        compatible:
+          const: awinic,aw88461
+    then:
+      required:
+        - reset-gpios
+        - firmware-name
+      properties:
+        awinic,sync-flag: false
   - if:
       properties:
         compatible:

