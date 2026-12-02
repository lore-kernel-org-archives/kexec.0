Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E70A8606A683
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 00:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U7Ov9/j8;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OezTy8aY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FkSCXQuEjN72Qu59EVeItljnnT76TyuuverwwE+ysiE=; b=U7Ov9/j8ri7qNgOaX0FDvj0j8O
	4Pm4+NiOrdtPNQPqi28cE5DxFhLLBrJdOiwWCkI3OFo5tXtVVMxmv+Wt4ZhEphS9USrvsNsb4OLTr
	oUDz4N289uVeZn3UXNP3mk4OIE2/4QDx6TgwHRL7Y0TOcSQvELxCkGqb9CnFlBcmoMt1lw/tRz2YD
	K8m2re8iMB6Qhj2y6sgYzGR7sPpCADmmP0Xt+HJG34e+oKaRknezpxNcCQIt3d9kIVjMwb8ipshB4
	Rf2J3YYRe+sEA+RvXzWPr3JfpAqojcRiYjJlWiep21asOImzIFuiiTENdkI+e+/PS0dKJeSL9piBD
	QvBnKdow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYOQ-00000009mE1-0i6o;
	Wed, 02 Dec 2026 00:40:18 +0000
Received: from mail-ot1-x346.google.com ([2607:f8b0:4864:20::346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYOD-00000009lso-0C2x
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 00:40:08 +0000
Received: by mail-ot1-x346.google.com with SMTP id 46e09a7af769-83edc5c5ae9so11250502a34.1
        for <kexec@lists.infradead.org>; Tue, 01 Dec 2026 16:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796172003; x=1796776803; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FkSCXQuEjN72Qu59EVeItljnnT76TyuuverwwE+ysiE=;
        b=OezTy8aYNaiSKKUIzhNJB+sXc9eiAPzade2eBJZ7CIH6rmmQYfmAzS9o4M7Vrge3mn
         YNRJkk54UZA5MhH8WBKccre0JKsr4qOPdagCNWAUJUKpfsX6bm9aDFL7uLkoceQYQMJn
         kvhwtbr0UCgGtS1+apQjtQ8OtWbWTySJhi8yoautSUbwsbioziUy48VmR7EPEjuHJpby
         EamaTMMOi0iPUy+aTeNSIrkOvC8PBzJf3I3qXa18zpbbyIaA9BRVM9/TZb33dLJ425iC
         xSUXLD4Bh/SVGcHT/GGfQ3WfTsbWTVRsXZXNNOAOCAA5mN/7/NNN7aVR4Lxiwd66oE2F
         SeIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172003; x=1796776803;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FkSCXQuEjN72Qu59EVeItljnnT76TyuuverwwE+ysiE=;
        b=dcmh4FLR7tVFqVOXVyGLpbYkjxLk0e7UosP5uLSULI+hw5yenTQ/aMa6sr9S2GFEvG
         Ik5p9oC3KZODOH6v78ilt1lPWhIQXJMAqrd4wmSpCmEojibqSV0T4wNgBhkVCu138Q/8
         KyUejf9mCeFDqDIonDN3HAG8cNsNh2Dg4uMeHpGA+ADczCekx2B+lh7KQD29BgEVI02W
         MKAA5/+wrhOA+2kk8RnyLifKqqsITk+6iOs14n84htotaYUroF8sCzueVXv08/P4mFP3
         QLtPl68dGhOnExgd7N0Dhu2ajKM73jP2hFdh5pWYs8KZRdGEH2n5qYEWJkp4446lokjg
         36Ww==
X-Gm-Message-State: APuU4Z+Yn3RF6n2JvAlg7mEfcqvXm/6cZNZNlfZAI24mb5IA9dIi3MYR
	6pBVbEw6QgdhlNqOGD7tJH1P2OAuWFjADPFCwgyLVyIu7G/B2FeKZyv9b20t2rr9DjFHCU+dRt6
	HVbnVRTSly0oAD1gHG3D2cO0gg4tjtoj7t5UVK+UpqyGy40HMVBElRYWZ3jYu1HIyrYuL4HgYEG
	wBUw6Wiqibj27OOJwhDNkPtSVL5CX/8dbKuHOYIIeJ4b1wzKFONQE=
X-Received: from ilec9-n2.prod.google.com ([2002:a05:6e02:6149:20b0:550:20ce:9237])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c40e:b0:571:76cb:b4d2 with SMTP id 5614622812f47-57a0b03eeabmr47147841b6e.38.1796172002960;
 Tue, 01 Dec 2026 16:40:02 -0800 (PST)
Date: Wed,  2 Dec 2026 00:39:41 +0000
In-Reply-To: <20261202003955.3607156-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202003955.3607156-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202003955.3607156-5-dmatlack@google.com>
Subject: [PATCH 04/18] selftests/liveupdate: Support building the kexec tests
 against nolibc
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
X-CRM114-CacheID: sfid-20261201_164005_125183_274506B5 
X-CRM114-Status: GOOD (  14.96  )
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

Add a NOLIBC=1 mode to the liveupdate selftests Makefile, which builds
the tests that run across kexec, and the init process that runs them in
vmtest.sh's VMs, as static binaries against nolibc.

vmtest.sh builds these binaries with its own compiler invocations
today, and this mode will let it use the Makefile instead. The
liveupdate test is not built in this mode since it uses the kselftest
harness, which requires libc. make clean removes the binaries of both
modes.

Fix two warnings in init.c that show up now that it is built with -Wall:
an unused variable, and status possibly being used uninitialized if
waitpid() fails.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 tools/testing/selftests/liveupdate/Makefile | 13 +++++++++++++
 tools/testing/selftests/liveupdate/init.c   |  4 ++--
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
index 31517a07f531..df0567e8ca15 100644
--- a/tools/testing/selftests/liveupdate/Makefile
+++ b/tools/testing/selftests/liveupdate/Makefile
@@ -1,6 +1,13 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
+# With NOLIBC=1, build the tests that run across kexec, and the init process
+# that runs them, as static binaries against nolibc. vmtest.sh uses this to
+# build the initrds for its VMs.
+ifeq ($(NOLIBC),)
 TEST_GEN_PROGS += liveupdate
+else
+TEST_GEN_FILES += init
+endif
 
 TEST_GEN_PROGS_EXTENDED += luo_kexec_simple
 TEST_GEN_PROGS_EXTENDED += luo_multi_session
@@ -12,6 +19,9 @@ TEST_FILES += do_kexec.sh
 include ../lib.mk
 include lib/libliveupdate.mk
 
+ifneq ($(NOLIBC),)
+CFLAGS += -static -nostdlib -nostdinc -I$(top_srcdir)/tools/include/nolibc
+endif
 CFLAGS += $(KHDR_INCLUDES)
 CFLAGS += -Wall -O2 -Wno-unused-function
 CFLAGS += -MD
@@ -31,4 +41,7 @@ $(TEST_GEN_PROGS) $(TEST_GEN_PROGS_EXTENDED): $(OUTPUT)/%: $(OUTPUT)/%.o $(LIBLI
 	$(CC) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) $(TARGET_ARCH) $< $(LIBLIVEUPDATE_O) $(LDLIBS) -o $@
 
 EXTRA_CLEAN += $(TEST_O)
+# Clean up the binaries of both modes regardless of NOLIBC.
+EXTRA_CLEAN += $(OUTPUT)/liveupdate $(OUTPUT)/liveupdate.o $(OUTPUT)/liveupdate.d
+EXTRA_CLEAN += $(OUTPUT)/init $(OUTPUT)/init.d
 EXTRA_CLEAN += $(TEST_DEP_FILES)
diff --git a/tools/testing/selftests/liveupdate/init.c b/tools/testing/selftests/liveupdate/init.c
index fb08bd58b9b9..824c9da2facf 100644
--- a/tools/testing/selftests/liveupdate/init.c
+++ b/tools/testing/selftests/liveupdate/init.c
@@ -115,7 +115,8 @@ static int run_test(int stage)
 		_exit(1);
 	}
 
-	waitpid(pid, &status, 0);
+	if (waitpid(pid, &status, 0) < 0)
+		return -1;
 
 	return (WIFEXITED(status) && WEXITSTATUS(status) == 0) ? 0 : -1;
 }
@@ -144,7 +145,6 @@ static int get_current_stage(void)
 int main(int argc, char *argv[])
 {
 	int current_stage;
-	int err;
 
 	if (mount_filesystems())
 		goto err_reboot;
-- 
2.56.1.911.g883d8bcb20-goog


