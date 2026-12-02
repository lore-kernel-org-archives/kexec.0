Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE138606A32E
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 00:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qYPSbbS2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=KvtAg/5/;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FTyZlI1y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=I7Ll2sM0uFEixR8B/jbdGEoKLsEc39/xwwBXET/rBtQ=; b=qYPSbbS2ZsI7AC76RKHdDC3qFs
	4ZEjjj9nDR8/3hdDJg3mGQ0xE9GavtgjAq+AgtRVpufh+sLjyd9AP5eaVWA121tuPYMKmJ769Ix3Q
	qEwJ7YLyfS7msIMFpxmu0S0oZnnqFm+KLfdmGQRB9KiYd2Kz0WTdRCb/fstAHW32S7ggKP5Gm9uYc
	a9866oCrgO1HNFXnL53paR9ipi1q4n40Y1mppqHNSix6nEIOlOfuruO9/M+HkzTEsxrW9wwEHytVS
	9pWTWW4F617KoSUHQVIHrXdlf3NxGYavb1h+kE9b75rcoHxcVWPhqsB1afXReA85+OiTS7oRHFH7l
	KqZwndJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYOm-00000009mqq-0vz9;
	Wed, 02 Dec 2026 00:40:40 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYOS-00000009mGt-1FKM
	for kexec@bombadil.infradead.org;
	Wed, 02 Dec 2026 00:40:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:From:Subject:
	Message-ID:References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=I7Ll2sM0uFEixR8B/jbdGEoKLsEc39/xwwBXET/rBtQ=; b=KvtAg/5/uHlMQLILjRzwhhTowf
	LWZkg9B7aqlgSk1rnjgsEVDQ7p2gAIyJ0/3s5CvzpAdYGwz/fM/Gw+zUCx7PVtglIXz7lnQvQULh3
	gp2wO19Kuk0d0BSvx/bgjG/Yg4ojiuZ/xtB2pMdr8LbqZx2V/66xo3iFLGCLXX7ksFaZQJ+2I+7U4
	b/R5yyHNuu/rmGerUK1nkNAXIeWHg6WPFlwcNbEoOGgtGM58/3d7TjsXhdaSjnO4WaFGeeHmCqSEQ
	rJNYYP7tB6wI6nq3erT+KCI/fZm/cN5fiQKFexx/AqacfuQSkvQINehOIO4J2bdi2QXjvbKvgIJF5
	9LSpUMkg==;
Received: from mail-ot1-x345.google.com ([2607:f8b0:4864:20::345])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYON-0000000BeGv-3Qzh
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 00:40:18 +0000
Received: by mail-ot1-x345.google.com with SMTP id 46e09a7af769-862a543c4bcso12705814a34.0
        for <kexec@lists.infradead.org>; Tue, 01 Dec 2026 16:40:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796172009; x=1796776809; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I7Ll2sM0uFEixR8B/jbdGEoKLsEc39/xwwBXET/rBtQ=;
        b=FTyZlI1yjgNQRqq+8HbeEvrvAKoQShyzY8RsNOMrXRplu0n5IP0jbflE+W/jSEz9Ti
         +FUJJKxXMUpM3UdH0vLyJTeUS9Ox219hUPexC0LalslKg39/W/w/+Ph/D8Oq+TZMm5ko
         9lpOo/BkB1SmiYI8x21x8eXf2xnTgnksmEBCEK3xNZKjHYISTQ0zJKFf+wEbfXhGQJci
         eQAwrfXRi3NHfRHVgwrA1OFfCdPVMdXN9tGx0KjWhizexHxzCxI7BZnV+37BDCTaFZrX
         AfVBZEmTFaMt89AxUWThfUGbLQzeQT4z6G4Qjk8d5h7xH4CDUIFJ5tLEXYCF0tdwpVU1
         0oMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172009; x=1796776809;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I7Ll2sM0uFEixR8B/jbdGEoKLsEc39/xwwBXET/rBtQ=;
        b=QWZ1kLVqS05HFH0Tjt2jqFRlQbKnp4h/vWrcQSjn3sS31IvbHbiPSnpl9uw/6Qu+9p
         gFirV8Kh1yQ8W0VVINJm5stgtjo2NVbiB3jKrr5382adprwEIW+e+yJAMy9dx/0XK+Ox
         ENHPGhunkNGKo8haQAWC27EJO87IEkKeVzFdExyxxzfoLg4TJ3ylwHevLxzq0WxrmLym
         okupBrB0RGX6hX8z8vfo9OWp/w1+VfDjL6E52e150bdUt2imEXPRuGPD38i/wcf0fSwF
         Ph0NGzkKa5eQbkGcq+XpVxZ0IbIb84D/eJK0mDynMLrX2Jy63vG2QlUBnpuCxOItY+hz
         iVSQ==
X-Gm-Message-State: APuU4Z8XZBci5vCFB4+dNVxDZLrwDxoiykY4CDWfjZu4s4XE7iqhLAyw
	Ist+py8Rw2h6Cuhwy7Rvwd9d06ZRcxtFIxRYGQde+lAHDUCG8dAj68taZMRuXtQhppgRmz4oNeE
	Q3py0iBsdrqDrWT/+X8KK5uPYAlEY9/kdvmTUNKo5LQrfeP+dALQDICmu+DQWPOl0jFhKTXIWuS
	h1QCV2DDU+ESJN12v34J6xwkffceq0z/TY/LVOxR29hTUkKc0N9Q8=
X-Received: from jahd12.prod.google.com ([2002:a05:6638:86cc:b0:61b:3a7f:4e5e])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:4fe3:b0:4b9:e6ab:d07a with SMTP id 5614622812f47-57a0a503358mr41224205b6e.26.1796172008690;
 Tue, 01 Dec 2026 16:40:08 -0800 (PST)
Date: Wed,  2 Dec 2026 00:39:46 +0000
In-Reply-To: <20261202003955.3607156-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202003955.3607156-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202003955.3607156-10-dmatlack@google.com>
Subject: [PATCH 09/18] selftests/liveupdate: Run tests in subdirectories from run-vmtests.sh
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
X-CRM114-CacheID: sfid-20261202_004016_448300_8579277D 
X-CRM114-Status: GOOD (  10.35  )
X-Spam-Score: -7.6 (-------)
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

Make run-vmtests.sh also run every test defined by a
<dir>/<test>.vmtest.sh file, so that tests in subdirectories can be
added without changing the list of tests in run-vmtests.sh.

Replace slashes in test names with underscores when naming log files,
since such test names include the subdirectory.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 tools/testing/selftests/liveupdate/run-vmtests.sh | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/liveupdate/run-vmtests.sh b/tools/testing/selftests/liveupdate/run-vmtests.sh
index c3d828cfd63b..2460ac955511 100755
--- a/tools/testing/selftests/liveupdate/run-vmtests.sh
+++ b/tools/testing/selftests/liveupdate/run-vmtests.sh
@@ -22,6 +22,13 @@ TEST_NAMES=(
 	"luo_stress_sessions"
 )
 
+# Tests in subdirectories are described by <dir>/<name>.vmtest.sh
+for test_def in "$SCRIPT_DIR"/*/*.vmtest.sh; do
+	[ -f "$test_def" ] || continue
+	test_def=${test_def#"$SCRIPT_DIR/"}
+	TEST_NAMES+=("${test_def%.vmtest.sh}")
+done
+
 function usage() {
 	cat <<EOF
 $0 [-k] [-o output_dir] [-h]
@@ -73,7 +80,7 @@ function main() {
 
 	for arch in "${TARGETS[@]}"; do
 		for test_name in "${TEST_NAMES[@]}"; do
-			log="$output_dir/${arch}_${test_name}.log"
+			log="$output_dir/${arch}_${test_name//\//_}.log"
 
 			printf "  -> %-8s %-24s ... " "$arch" "$test_name"
 
-- 
2.56.1.911.g883d8bcb20-goog


