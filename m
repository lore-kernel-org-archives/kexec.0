Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB1C560A261F
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 00:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fr4/1AEw;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VlN37RMX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=43Iit3IWV1Iw56A/lAmfjsB6VdP5DsVPwlhQLf9aGf4=; b=fr4/1AEw71I8ZTP6MNxWQjeyQq
	9OufVnfCQozUstL0D4tNfeI3uIsKCbrS48DYc6g9xZUFxQ+Prug7anRUG68sIM/rUmJirIB4MBl7X
	769PE4GXkMbA255idliZE2y6iRa+WH9CD7dZzBEuCuYLUwDPhuMmvT7JhDxxhcMQ6JiMntFx7la6M
	JMmGfEp8hivVObn7Gf4cQARE3Kf5nrC/2XdTxIRTacWX4UeBAXX0/RsPYTn6Np53PvDEkHPNc11aB
	r02xOglfKhDvyR2AdZBL11zPBYkDR0VC/1i+cDQzTZR4EgmR7p3vgN7TsLWLML1Ez4XAatPCeTz5j
	qYm2ufkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYOF-00000009lwH-2RJJ;
	Wed, 02 Dec 2026 00:40:07 +0000
Received: from mail-oi1-x245.google.com ([2607:f8b0:4864:20::245])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYOB-00000009lrw-2DbT
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 00:40:04 +0000
Received: by mail-oi1-x245.google.com with SMTP id 5614622812f47-4db3db8687fso16132331b6e.0
        for <kexec@lists.infradead.org>; Tue, 01 Dec 2026 16:40:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796172002; x=1796776802; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=43Iit3IWV1Iw56A/lAmfjsB6VdP5DsVPwlhQLf9aGf4=;
        b=VlN37RMX/GMJ6gCHQ7HcBEV/qDxsigiQ9gnt5lZG9HgmLc8dub4QqibsFv+pJ+YjWy
         OYGOmLFQZ2QvAADVBnb3k1x6cOob8s2DiYNq+yCZa+3B5BvHS5UAT3I/N8WnZPQgnCd1
         9Ea90ou3tHIcwfjeL56LbypkIE23vcbNgE8yBVuXbMn/BdFQDOGRX3H97HMWttMnFOfQ
         g62uz21j0rGEH8Y0wD1EynR1sduFwd+xpMHp7n1OGitCy0iNC6aEuAI6op6yhfz41spn
         9X89ugLqK6d7d0S694sgZ+GfgA4YwJ8JawTqxyXEfUQCnbm2aNvnIZ2s33yLKpxE2Ekx
         aPKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172002; x=1796776802;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=43Iit3IWV1Iw56A/lAmfjsB6VdP5DsVPwlhQLf9aGf4=;
        b=WAVyJrgSKOVrb44uOYKU4fnGol1/g/KcBG2KD6Gzl3fovtwCO9ENV/ZiR7skxTHClu
         pjMFPI6B70eqD1iTdJCrULauutaaIOR8F81ObqrMBqOWRCcnWaNn23D6TP6/CnTZXrP/
         LNJqEQXvwKdTe1xozSq4OqdFbxsXaB0JokJUaEXL2amWb2p5N0uvcGzSuP+Jrsrb9DM2
         5D9MPe1CoJQr8n81qwa0u/KuovWuuiBR47EVs16u50uMSFX7bQVrfafLhSRzJJbLwV9o
         s5WBjcjCrSUwrqwGvJsfBa/rJyk56SkEAaSDw3Jmh9MbvtXCY56EJMTPsmhq86TISoCy
         L45Q==
X-Gm-Message-State: APuU4Z8Gprog+YdSk+TkUh+fMAG/sTxkI2284VMr8J7/sDllKCDwIkMH
	NU7twuN+RcBVuW41nYUtWYVCf6laLMQVm1Z5KWKTOJXYE0D4ejGn2+pRiLUBjxXk4PrJiMgwlb0
	78/roYJHj7xX+UgL+gI0r3kBlOTjzCkTiJDDUtbobjO1uJX+27WTdYQN279ZMdKVSTGnH6Btxot
	RaVDvlXMdR1CoFxvV57sI9q1qPNFEbYJ6pFjHouk8vEq7rscXT8eY=
X-Received: from ilbej4-n2.prod.google.com ([2002:a05:6e02:4e04:20b0:543:4359:a143])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:10c1:b0:575:d57b:6f54 with SMTP id 5614622812f47-57a0771508cmr42175856b6e.5.1796172001841;
 Tue, 01 Dec 2026 16:40:01 -0800 (PST)
Date: Wed,  2 Dec 2026 00:39:40 +0000
In-Reply-To: <20261202003955.3607156-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202003955.3607156-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202003955.3607156-4-dmatlack@google.com>
Subject: [PATCH 03/18] selftests/liveupdate: Build objects in $(OUTPUT)
From: David Matlack <dmatlack@google.com>
To: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
	linux-riscv@lists.infradead.org
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
	Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_164003_605342_DE80EDAD 
X-CRM114-Status: GOOD (  11.19  )
X-Spam-Score: -9.5 (---------)
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Build the objects of the test programs in $(OUTPUT), next to the
programs, rather than in the source directory.

The programs depend on %.o, which is relative to the source directory,
so make builds the objects there with its implicit rule even when
building with O= or OUTPUT=. Make the programs depend on
$(OUTPUT)/%.o instead, and add an explicit rule for it that also
creates the object's directory, so that programs can live in
subdirectories.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 tools/testing/selftests/liveupdate/Makefile | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
index 634211c66652..31517a07f531 100644
--- a/tools/testing/selftests/liveupdate/Makefile
+++ b/tools/testing/selftests/liveupdate/Makefile
@@ -23,7 +23,11 @@ TEST_DEP_FILES := $(patsubst %.o, %.d, $(LIBLIVEUPDATE_O))
 TEST_DEP_FILES += $(patsubst %.o, %.d, $(TEST_O))
 -include $(TEST_DEP_FILES)
 
-$(TEST_GEN_PROGS) $(TEST_GEN_PROGS_EXTENDED): $(OUTPUT)/%: %.o $(LIBLIVEUPDATE_O)
+$(TEST_O): $(OUTPUT)/%.o: %.c
+	$(Q)mkdir -p $(@D)
+	$(CC) $(CFLAGS) $(CPPFLAGS) $(TARGET_ARCH) -c $< -o $@
+
+$(TEST_GEN_PROGS) $(TEST_GEN_PROGS_EXTENDED): $(OUTPUT)/%: $(OUTPUT)/%.o $(LIBLIVEUPDATE_O)
 	$(CC) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) $(TARGET_ARCH) $< $(LIBLIVEUPDATE_O) $(LDLIBS) -o $@
 
 EXTRA_CLEAN += $(TEST_O)
-- 
2.56.1.911.g883d8bcb20-goog


