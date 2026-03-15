from fastapi import APIRouter

from .region import router as region_router
from .ec2_cost import router as cost_router
from .ec2_low_cpu import router as idle_router
from .rightsize_recommendations import router as rightsize_router
from .global_inventory import router as global_router
from .ec2_start import router as start_router
from .ec2_stop import router as stop_router
from .schedule_shutdown import router as schedule_router
from .auto_termination import router as terminate_router
from .budget_guardrails import router as budget_router

router = APIRouter(prefix="/ec2", tags=["EC2"])

router.include_router(region_router)
router.include_router(cost_router)
router.include_router(idle_router)
router.include_router(rightsize_router)
router.include_router(global_router)
router.include_router(start_router)
router.include_router(stop_router)
router.include_router(schedule_router)
router.include_router(terminate_router)
router.include_router(budget_router)
