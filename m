Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874A1606A339
	for <kexec@archiver.kernel.org>; Tue, 22 Dec 2026 04:52:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kEcpy6Dq;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=qwH5swjE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WHL8chAmNMenLga/cic9B1jdvODBfBwxNKuuZKKUKUo=; b=kEcpy6DqFwsUXeL4Z3QhQBj+b4
	4EchjCEOTPxbtHzQ/zGlJT7GTQLFl59ecD/Mu+hyYcETxnyDOBqlej38VdGDc3ByK0QOsrtiHdwWY
	xTP33Z0kP7hjI+3L3Zj0owE23WdnfwfXgBsyi7KsiCcn5Ax/bVjU7D8iDmmIlQtJMZi8nY65cgl6U
	Zu25CpQK7rUwtdKwNbTq+eeifw7xFIFNUYojti3Sjlk/Oke/15oVEzy02Xg9gcF9vDChJncYgbJev
	jn7Nh0BFy3VF7x9KAEPAHNeHmBAxGYzB8Xpv9QWXVv7CfznA1oeR6ZL9ASyf1JF+26D+9PGPP3GdH
	aVPsqVTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrrM-00000009hhX-0aWS;
	Tue, 22 Dec 2026 04:52:24 +0000
Received: from canpmsgout01.his.huawei.com ([113.46.200.216])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrrJ-00000009hgk-0Pvi
	for kexec@lists.infradead.org;
	Tue, 22 Dec 2026 04:52:23 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=WHL8chAmNMenLga/cic9B1jdvODBfBwxNKuuZKKUKUo=;
	b=qwH5swjE0IT8vbjULCvlM0oJuIr3A+cXoOY5PqfDJWFZDAVhn1EV6AdFXSTU4chmmAsgoqra4
	RuDw6UUoBpZ1d4wrdT58bMxr4n3u3NzaTM40lgCVeBp0OLgRvhJREuTFOpo1Gh6btuX+25XB24E
	pkB5Eu5qiDoDvJamIolqGMw=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jtjPL6GFdz1T4Fx;
	Tue, 22 Dec 2026 12:50:46 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id 10F464057F;
	Tue, 22 Dec 2026 12:52:15 +0800 (CST)
Received: from localhost.localdomain (10.50.159.234) by
 kwepemo200009.china.huawei.com (7.202.195.26) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 22 Dec 2026 12:52:14 +0800
From: Long Wei <longwei27@huawei.com>
To: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
CC: Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton
	<akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>,
	<linux-mm@kvack.org>, <kexec@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<hewenliang4@huawei.com>, Long Wei <longwei27@huawei.com>
Subject: [PATCH v5 0/2] mm: memfd_luo: reject seal additions while the memfd is preserved
Date: Tue, 22 Dec 2026 12:50:03 +0800
Message-ID: <20261222045005.1049317-1-longwei27@huawei.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemo200009.china.huawei.com (7.202.195.26)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_205221_852597_C56C0957 
X-CRM114-Status: GOOD (  12.56  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

memfd_add_seals() now rejects seal additions with -EBUSY whenever the
shmem mapping is frozen and the call would add new seal bits, the same
mechanism that already rejects ftruncate, fallocate and past-EOF writes
while a memfd is preserved.

The interval matches the existing restrictions: from preserve() until
unpreserve(), and after retrieve() until finish().  Seals that are
already present stay addable as a no-op; in-range content writes remain
allowed too, as the folios are preserved in place, so writes to them
carry over naturally up to the kexec.

Patch 2 adds a non-kexec case to liveupdate.c: while a memfd is
preserved, adding a new seal must fail with -EBUSY, re-adding an
existing seal must succeed, a memfd that already has F_SEAL_SEAL must
fail with -EPERM, and sealing must work again once the session is closed
and the memfd unpreserved.

This series applies on the current next branch of liveupdate.git, at
commit 175f2dcb87f9 ("Merge branch 'luo-internal-api' into next").

Changes in v5:
- Trim both commit messages per Pasha's review and collect his
  Reviewed-by.

Changes in v4:
- Only reject seal additions that would add new seal bits: re-adding
  a seal the memfd already has stays a successful no-op, consistent
  with memfd_add_seals()'s idempotency and with shmem_setattr(),
  which allows the same-size no-op truncate while the mapping is
  frozen.
- Reject in the right order: the permanent F_SEAL_SEAL -EPERM takes
  precedence over the temporary frozen -EBUSY.
- Extend the selftest to cover the idempotent no-op and the
  F_SEAL_SEAL precedence.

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

 include/linux/shmem_fs.h                      |  6 ++
 mm/memfd.c                                    | 13 ++++
 mm/memfd_luo.c                                |  5 +-
 .../testing/selftests/liveupdate/liveupdate.c | 62 +++++++++++++++++++
 4 files changed, 82 insertions(+), 4 deletions(-)

-- 
2.43.0


