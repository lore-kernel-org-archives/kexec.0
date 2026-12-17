Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F49606A329
	for <kexec@archiver.kernel.org>; Thu, 17 Dec 2026 11:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JU2GQOcD;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=u08d6oLG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ivmYuf9YJbSSg8UdYX8h3WpHn9TAcywxSFKrXMjaItU=; b=JU2GQOcD9pI3zUu+51nrWuRJf3
	LOJNecmeiXp3D7rjP0sVSfQpeiQ+fMMCpLtJVzOOJurKjy+45zmpJBwsKILbekYKb5SYHD6rx4uln
	AoixcbthVY2wCIq3B4CbK9/14MaM7ofMd+8UEHcRMJysq6cn6L3ZMNDgLYf7VBwNxzRUwED32Jba2
	gepMf30EkUFWN/8u8hsgxEP5pMaH40dFnWZqeE2juzoMckfWEdGRF75+ChccufbiuZsn2pLAgxkBC
	KEDxTIudpHaJfplpYNp8LMcP8+YzZjq0ZNO+A67sVOk/HQPQd6ORabVwuPWtvbWJ6a3RM2Mqlctqb
	RIQcf/0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9ra-0000000GclG-3Y6W;
	Thu, 17 Dec 2026 11:41:34 +0000
Received: from canpmsgout01.his.huawei.com ([113.46.200.216])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9rP-0000000Gcg8-3Lda
	for kexec@lists.infradead.org;
	Thu, 17 Dec 2026 11:41:32 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=ivmYuf9YJbSSg8UdYX8h3WpHn9TAcywxSFKrXMjaItU=;
	b=u08d6oLGFF3vqWvRFcQgcQRQZmk9iuHQKd4YhBzPwNeNQoy83Uh3IHBqIm0Q7s4fFPfEeHQ0d
	64/Lf+u4g5gJqACzJjq4sTGXB/uXZ27ZJ2hSTP5szvP7uWRCB0k4obqkEMiyZ9apYFPwYcyvbNm
	Kp7BtxOgRQbWFp4QdnioemM=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jqpjk6wzlz1T4Fl;
	Thu, 17 Dec 2026 19:39:54 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id 60D5140579;
	Thu, 17 Dec 2026 19:41:16 +0800 (CST)
Received: from localhost.localdomain (10.50.159.234) by
 kwepemo200009.china.huawei.com (7.202.195.26) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 17 Dec 2026 19:41:13 +0800
From: Long Wei <longwei27@huawei.com>
To: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
CC: Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton
	<akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>,
	<linux-mm@kvack.org>, <kexec@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<hewenliang4@huawei.com>, Long Wei <longwei27@huawei.com>
Subject: [PATCH v3 0/2] mm: memfd_luo: reject seal additions while the memfd is preserved
Date: Thu, 17 Dec 2026 19:38:18 +0800
Message-ID: <20261217113820.220143-1-longwei27@huawei.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemo200009.china.huawei.com (7.202.195.26)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_034125_529613_F01D1057 
X-CRM114-Status: GOOD (  10.94  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

v2 tried to paper over the loss by resampling the seals at freeze time.
Following Pasha's suggestion, v3 drops that approach and instead makes
the preserved state consistent: memfd_add_seals() now rejects seal
additions with -EBUSY whenever the shmem mapping is frozen, the same
mechanism that already rejects ftruncate, fallocate and past-EOF writes
while a memfd is preserved.

The interval matches the existing restrictions: from preserve() until
unpreserve(), and after retrieve() until finish(). In-range content
writes remain allowed: the folios are preserved in place, so writes to
them carry over naturally up to the kexec.

Patch 2 replaces the v2 kexec round-trip selftest binary with a
non-kexec case in liveupdate.c, per Pasha's suggestion: while a memfd
is preserved F_ADD_SEALS must fail with -EBUSY, and sealing must work
again once the session is closed and the memfd unpreserved.

This applies on the current next branch of liveupdate.git, at
commit 175f2dcb87f9 ("Merge branch 'luo-internal-api' into next").

Changes in v3:
- Rework the fix per Pasha's direction: reject seal additions in
  memfd_add_seals() via the shmem frozen flag instead of resampling
  the seals at freeze time. The -EBUSY errno keeps the condition
  reversible, as it goes away when the live update completes, is
  cancelled, or the session finishes (Pasha Tatashin).
- Drop the kexec round-trip selftest binary and the syscall fallback
  macros Mike reviewed; add a non-kexec case directly to the
  liveupdate.c test suite, built on the existing liveupdate test
  framework and helpers (Pasha Tatashin, Mike Rapoport).

Changes in v2:
- Add an __NR_fcntl64 fallback to LUO_FCNTL_NR in the selftest so it also
  builds on 32-bit architectures using the generic syscall table (riscv32,
  csky, nios2), where __NR_fcntl does not exist.


Long Wei (2):
  mm/memfd: reject seal additions while the mapping is frozen
  selftests/liveupdate: verify seals cannot be added while preserved

 include/linux/shmem_fs.h                      |  6 +++
 mm/memfd.c                                    | 13 +++++++
 mm/memfd_luo.c                                |  5 +--
 .../testing/selftests/liveupdate/liveupdate.c | 38 +++++++++++++++++++
 4 files changed, 58 insertions(+), 4 deletions(-)

-- 
2.43.0


